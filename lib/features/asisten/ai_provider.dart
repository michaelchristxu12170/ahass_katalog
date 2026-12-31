import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

typedef Giliran = ({bool dariUser, String teks});
typedef AlatAi = ({
  String nama,
  String deskripsi,
  Map<String, String> argumen, // semua bertipe string dan opsional
  Future<Object> Function(Map<String, dynamic>) jalankan,
});

/// Netral terhadap penyedia. Loop tool ditangani di dalam implementasi.
abstract class AiProvider {
  /// Memutus permintaan yang sedang berjalan.
  void batal();

  Future<String> kirim({
    required String sistem,
    required List<Giliran> riwayat,
    required List<AlatAi> alat,
    Uint8List? gambar,
  });
}

class GeminiProvider implements AiProvider {
  GeminiProvider(this.apiKey, this.model);

  final String apiKey;
  final String model;
  HttpClient? _klien;
  bool _batal = false;

  @override
  void batal() {
    _batal = true;
    _klien?.close(force: true);
  }

  @override
  Future<String> kirim({
    required String sistem,
    required List<Giliran> riwayat,
    required List<AlatAi> alat,
    Uint8List? gambar,
  }) async {
    final isi = <Object>[
      for (final (i, g) in riwayat.indexed)
        {
          'role': g.dariUser ? 'user' : 'model',
          'parts': [
            {'text': g.teks},
            if (gambar != null && i == riwayat.length - 1)
              {
                'inlineData': {
                  'mimeType': 'image/png',
                  'data': base64Encode(gambar),
                },
              },
          ],
        },
    ];
    for (var putaran = 0; putaran < 5; putaran++) {
      final jawab = await _post({
        'systemInstruction': {
          'parts': [
            {'text': sistem},
          ],
        },
        'contents': isi,
        'tools': [
          {
            'functionDeclarations': [
              for (final a in alat)
                {
                  'name': a.nama,
                  'description': a.deskripsi,
                  if (a.argumen.isNotEmpty)
                    'parameters': {
                      'type': 'object',
                      'properties': {
                        for (final e in a.argumen.entries)
                          e.key: {'type': 'string', 'description': e.value},
                      },
                    },
                },
            ],
          },
        ],
      });
      final konten = (jawab['candidates'] as List?)?.firstOrNull?['content'];
      final parts = (konten?['parts'] as List?) ?? const [];
      final panggilan = [for (final p in parts) ?p['functionCall']];
      if (panggilan.isEmpty) {
        final teks = [
          for (final p in parts)
            if (p['thought'] != true) ?p['text'],
        ].join();
        return teks.isEmpty ? 'Tidak ada jawaban. Coba ulangi.' : teks;
      }
      // Konten model dikirim balik utuh (termasuk thoughtSignature).
      isi.add(konten as Object);
      final hasil = <Object>[];
      for (final c in panggilan) {
        final a = alat.where((x) => x.nama == c['name']).firstOrNull;
        hasil.add({
          'functionResponse': {
            'id': ?c['id'],
            'name': c['name'],
            'response': {
              'result': a == null
                  ? 'Tool tidak dikenal'
                  : await a.jalankan(
                      (c['args'] as Map<String, dynamic>?) ?? {},
                    ),
            },
          },
        });
      }
      isi.add({'role': 'user', 'parts': hasil});
    }
    return 'Pencarian data terlalu panjang. Persempit pertanyaannya.';
  }

  Future<Map<String, dynamic>> _post(Object badan) async {
    if (_batal) throw 'Dibatalkan.';
    final klien = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    _klien = klien;
    try {
      final req = await klien.postUrl(
        Uri.https(
          'generativelanguage.googleapis.com',
          '/v1beta/models/$model:generateContent',
        ),
      );
      if (_batal) throw 'Dibatalkan.';
      req.headers
        ..contentType = ContentType.json
        ..set('x-goog-api-key', apiKey);
      req.add(utf8.encode(jsonEncode(badan)));
      final res = await req.close().timeout(const Duration(seconds: 60));
      final teks = await res
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 60));
      if (res.statusCode != 200) throw _pesanGalat(res.statusCode, teks);
      return jsonDecode(teks) as Map<String, dynamic>;
    } on IOException {
      throw _batal ? 'Dibatalkan.' : 'Tidak bisa terhubung. Periksa internet.';
    } on TimeoutException {
      throw 'Server terlalu lama menjawab. Coba lagi sebentar.';
    } on FormatException {
      throw 'Balasan server tidak terbaca. Coba lagi.';
    } finally {
      klien.close(force: true);
    }
  }

  /// Pesan singkat; JSON mentah dari server tidak ditampilkan.
  String _pesanGalat(int kode, String badan) => switch (kode) {
    429 => 'Batas kuota gratis tercapai. Tunggu sebentar, atau ganti model di Setelan.',
    503 =>
      'Model sedang ramai. Coba lagi sebentar, atau ganti model di Setelan.',
    500 || 502 || 504 => 'Server Gemini bermasalah. Coba lagi sebentar.',
    404 => 'Model "$model" tidak tersedia. Ganti nama model di Setelan.',
    401 || 403 => 'API key ditolak. Periksa di Setelan.',
    400 when badan.contains('API key') =>
      'API key tidak valid. Periksa di Setelan.',
    400 => 'Permintaan ditolak. Hapus chat lalu coba lagi.',
    _ => 'Gemini gagal (kode $kode). Coba lagi.',
  };
}

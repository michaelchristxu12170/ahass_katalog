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
    final klien = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await klien.postUrl(
        Uri.https(
          'generativelanguage.googleapis.com',
          '/v1beta/models/$model:generateContent',
        ),
      );
      req.headers
        ..contentType = ContentType.json
        ..set('x-goog-api-key', apiKey);
      req.add(utf8.encode(jsonEncode(badan)));
      final res = await req.close().timeout(const Duration(seconds: 60));
      final teks = await res.transform(utf8.decoder).join();
      if (res.statusCode != 200) {
        throw switch (res.statusCode) {
          429 => 'Kuota gratis habis atau terlalu cepat. Coba lagi nanti.',
          404 => 'Model "$model" tidak tersedia. Ganti di Setelan.',
          401 || 403 => 'API key ditolak. Periksa di Setelan.',
          _ => 'Gemini error ${res.statusCode}: $teks',
        };
      }
      return jsonDecode(teks) as Map<String, dynamic>;
    } on IOException {
      throw 'Tidak bisa terhubung. Periksa internet.';
    } on TimeoutException {
      throw 'Waktu habis menunggu jawaban.';
    } finally {
      klien.close(force: true);
    }
  }
}

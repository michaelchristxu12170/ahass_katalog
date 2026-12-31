import '../../core/database/app_database.dart';
import '../../core/utils/rupiah.dart';
import '../../core/utils/normalize.dart';
import 'ai_provider.dart';
import 'draf.dart';

/// Semua akses lewat readAll(): hanya SELECT.
Future<({List<String> part, List<String> motor, List<AlatAi> alat})>
dataAsisten(AppDatabase db, [List<Draf>? draf]) async {
  final d = await db.backupDao.readAll();
  final motor = {
    for (final m in d.motorList)
      m.id:
          '#${m.id} ${m.nama} ${m.subVarian} ${m.kodeModel} '
          '${m.tahunMulai}-${m.tahunSelesai ?? 'kini'} ${m.kategori ?? ''}',
  };
  String baris(Sparepart s) =>
      '${s.kodePart} | ${s.namaResmi} | ${s.namaPasaran ?? '-'} | ${s.moving} | '
      'CDN ${rupiah(s.hargaCdn)} | jual ${rupiah(s.hargaJual)} | '
      'selisih ${teksSelisih(s.hargaCdn, s.hargaJual)} | '
      'catatan: ${s.catatan ?? '-'} | motor: '
      '${d.relasi.where((r) => r.sparepartId == s.id).map((r) => motor[r.motorId]).join('; ')}';
  List<String> saring(bool Function(Sparepart) uji) =>
      d.parts.where(uji).map(baris).toList();
  AlatAi alat(
    String nama,
    String ket,
    Object Function(Map<String, dynamic>) f, [
    Map<String, String> argumen = const {},
  ]) => (
    nama: nama,
    deskripsi: ket,
    argumen: argumen,
    jalankan: (a) async => f(a),
  );

  return (
    part: d.parts.map(baris).toList(),
    motor: motor.values.toList(),
    alat: [
      alat(
        'propose_sparepart_draft',
        'Buat kartu draf sparepart (tidak menyimpan). Panggil daftar_motor dulu.',
        (a) {
          String t(String k) => '${a[k] ?? ''}'.trim();
          final kode = normalizeKode(t('kode_part'))
              .replaceAll(RegExp(r'[-\s]'), '');
          final ada = d.parts
              .where((s) => s.kodePart.replaceAll('-', '') == kode)
              .firstOrNull;
          final ids = {
            for (final x in t('motor_ids').split(','))
              if (int.tryParse(x.replaceAll('#', '').trim()) case final id?
                  when motor.containsKey(id))
                id,
          };
          draf?.add(
            Draf(
              motor: false,
              isi: {
                'kode_part': kode,
                'nama_resmi': t('nama_resmi'),
                'nama_pasaran': t('nama_pasaran'),
                'moving': t('moving') == 'slow' ? 'slow' : 'fast',
                for (final k in ['harga_cdn', 'harga_jual'])
                  if (int.tryParse(t(k)) != null) k: t(k),
                'catatan': [
                  'Draf AI — cek ulang kode, tahun & kecocokan.',
                  if (t('catatan').isNotEmpty) t('catatan'),
                  if (t('motor_luar').isNotEmpty)
                    'Motor di luar database: ${t('motor_luar')}.',
                ].join(' '),
              },
              motorIds: ids,
              motorTeks: [for (final id in ids) motor[id]!],
              ada: ada,
            ),
          );
          return ada == null
              ? 'Kartu draf ditampilkan'
              : 'Kode sudah ada: ${baris(ada)}';
        },
        {
          'kode_part': 'kode part; kosongkan jika tidak yakin',
          'nama_resmi': 'nama resmi',
          'nama_pasaran': 'istilah bengkel',
          'moving': 'fast atau slow',
          'motor_ids': 'id motor lokal dipisah koma, dari daftar_motor',
          'motor_luar': 'motor cocok yang tidak ada di database',
          'harga_cdn': 'angka saja, HANYA jika disebut pengguna',
          'harga_jual': 'angka saja, HANYA jika disebut pengguna',
          'catatan': 'generasi/tahun perkiraan dan ambiguitas',
        },
      ),
      alat(
        'propose_motor_draft',
        'Buat kartu draf motor (tidak menyimpan)',
        (a) {
          String t(String k) => '${a[k] ?? ''}'.trim();
          final mirip = d.motorList.any(
            (m) =>
                m.nama.toLowerCase() == t('nama').toLowerCase() &&
                m.kodeModel.toLowerCase() == t('kode_model').toLowerCase(),
          );
          draf?.add(
            Draf(
              motor: true,
              isi: {
                for (final k in [
                  'nama',
                  'sub_varian',
                  'kode_model',
                  'tahun_mulai',
                  'tahun_selesai',
                ])
                  k: t(k),
                if (['matic', 'bebek', 'sport'].contains(t('kategori')))
                  'kategori': t('kategori'),
                'catatan': [
                  'Draf AI — cek ulang kode, tahun & kecocokan.',
                  if (mirip) 'Motor dengan nama dan kode ini sudah ada.',
                  t('catatan'),
                ].join(' '),
              },
            ),
          );
          return mirip
              ? 'Kartu dibuat, motor serupa sudah ada'
              : 'Kartu draf ditampilkan';
        },
        {
          'nama': 'nama motor',
          'sub_varian': 'sub-varian',
          'kode_model': 'kode model',
          'tahun_mulai': '4 digit',
          'tahun_selesai': '4 digit, kosong jika masih produksi',
          'kategori': 'matic, bebek, atau sport',
          'catatan': 'ambiguitas',
        },
      ),
      alat(
        'cari_sparepart',
        'Cari sparepart lokal berdasarkan kode, nama, atau motor',
        (a) {
          final k = '${a['kata'] ?? ''}'.toLowerCase().split(' ');
          return saring((s) {
            final t = baris(s).toLowerCase();
            return k.every(t.contains);
          });
        },
        {'kata': 'kata kunci, dipisah spasi'},
      ),
      alat('daftar_motor', 'Semua motor di database lokal', (_) {
        return motor.values.toList();
      }),
      alat(
        'part_belum_berharga',
        'Part yang harga CDN atau jualnya kosong',
        (_) => saring((s) => s.hargaCdn == null || s.hargaJual == null),
      ),
      alat(
        'part_tanpa_motor',
        'Part tanpa relasi motor',
        (_) => saring((s) => !d.relasi.any((r) => r.sparepartId == s.id)),
      ),
      alat(
        'part_belum_verifikasi',
        'Part berlabel Verifikasi kode ke DMS',
        (_) =>
            saring((s) => (s.catatan ?? '').contains('Verifikasi kode ke DMS')),
      ),
      alat(
        'ringkasan_data',
        'Jumlah data katalog',
        (_) => {
          'sparepart': d.parts.length,
          'motor': d.motorList.length,
          'relasi': d.relasi.length,
        },
      ),
    ],
  );
}

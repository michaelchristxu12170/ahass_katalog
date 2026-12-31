import '../../core/database/app_database.dart';
import '../../core/utils/rupiah.dart';
import 'ai_provider.dart';

/// Semua akses lewat readAll(): hanya SELECT.
Future<({List<String> part, List<String> motor, List<AlatAi> alat})>
dataAsisten(AppDatabase db) async {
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

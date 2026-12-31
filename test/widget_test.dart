import 'package:ahass_katalog/core/seed/motor_seed.dart';
import 'package:ahass_katalog/core/seed/sparepart_seed.dart';
import 'package:ahass_katalog/core/services/backup_service.dart';
import 'package:ahass_katalog/core/utils/normalize.dart';
import 'package:ahass_katalog/core/utils/rupiah.dart';
import 'package:ahass_katalog/core/utils/selisih.dart';
import 'package:ahass_katalog/features/motor/motor_filter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('kode part dinormalisasi', () {
    expect(normalizeKode('  06455-k59-a71 '), '06455-K59-A71');
  });

  test('selisih null jika harga tidak lengkap', () {
    expect(hitungSelisih(null, 1000), isNull);
    expect(hitungSelisih(0, 1000), isNull);
    expect(hitungSelisih(1000, null), isNull);
    expect(hitungSelisih(1000, 1200)?.rupiah, 200);
  });

  test('seed motor tidak ganda dan tahunnya urut', () {
    final kunci = {
      for (final (nama, sub, kode, mulai, _, _) in daftarMotorAwal)
        '$nama|$sub|$kode|$mulai',
    };
    expect(kunci.length, daftarMotorAwal.length);
    for (final (_, _, _, mulai, selesai, _) in daftarMotorAwal) {
      expect(selesai == null || selesai >= mulai, isTrue);
    }
  });

  test('cari motor berdasarkan teks dan tahun', () {
    bool cocok(String q) =>
        cocokMotor(q, teks: 'BeAT eSP K81', mulai: 2016, selesai: 2019);
    expect(cocok('beat 2018'), isTrue);
    expect(cocok('k81'), isTrue);
    expect(cocok('2020'), isFalse);
  });

  test('format rupiah', () {
    expect(rupiah(null), '-');
    expect(rupiah(1250000), 'Rp 1.250.000');
    expect(rupiah(-500), '-Rp 500');
    expect(teksSelisih(10000, 12500), 'Rp 2.500 (25,0%)');
    expect(teksSelisih(0, 12500), '-');
  });

  test('seed sparepart: kode unik dan relasi menunjuk motor di seed', () {
    final motor = {
      for (final (nama, _, kode, _, _, _) in daftarMotorAwal) (nama, kode),
    };
    final kode = {for (final s in daftarSparepartAwal) normalizeKode(s.kode)};
    expect(kode.length, daftarSparepartAwal.length);
    for (final s in daftarSparepartAwal) {
      expect(motor.containsAll(s.motor), isTrue, reason: s.kode);
    }
  });

  test('validasi backup', () {
    String json(String app, String foto) =>
        '{"app":"$app","versi":1,"dibuat":"2026-12-31T10:00:00",'
        '"motors":[],"spareparts":[],"sparepart_motors":[],"foto":$foto}';
    expect(bacaBackup(json('ahass_katalog', '{}')).parts, isEmpty);
    for (final salah in [
      'bukan json',
      json('lain', '{}'),
      json('ahass_katalog', '{"../x.jpg":""}'),
    ]) {
      expect(() => bacaBackup(salah), throwsFormatException);
    }
  });
}

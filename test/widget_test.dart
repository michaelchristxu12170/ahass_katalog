import 'package:ahass_katalog/core/seed/motor_seed.dart';
import 'package:ahass_katalog/core/utils/normalize.dart';
import 'package:ahass_katalog/core/utils/selisih.dart';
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
      for (final (nama, sub, kode, mulai, _) in daftarMotorAwal)
        '$nama|$sub|$kode|$mulai',
    };
    expect(kunci.length, daftarMotorAwal.length);
    for (final (_, _, _, mulai, selesai) in daftarMotorAwal) {
      expect(selesai == null || selesai >= mulai, isTrue);
    }
  });
}

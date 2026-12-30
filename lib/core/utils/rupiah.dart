import 'selisih.dart';

String rupiah(int? n) {
  if (n == null) return '-';
  final angka = n.abs().toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return '${n < 0 ? '-' : ''}Rp $angka';
}

String teksSelisih(int? cdn, int? jual) {
  final s = hitungSelisih(cdn, jual);
  if (s == null) return '-';
  final persen = s.persen.toStringAsFixed(1).replaceAll('.', ',');
  return '${rupiah(s.rupiah)} ($persen%)';
}

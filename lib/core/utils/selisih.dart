/// null berarti UI menampilkan "-".
({int rupiah, double persen})? hitungSelisih(int? hargaCdn, int? hargaJual) {
  if (hargaCdn == null || hargaCdn == 0 || hargaJual == null) return null;
  final rupiah = hargaJual - hargaCdn;
  return (rupiah: rupiah, persen: rupiah / hargaCdn * 100);
}

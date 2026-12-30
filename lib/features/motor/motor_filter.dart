/// Semua kata harus cocok. Angka 4 digit juga dicocokkan ke rentang tahun.
bool cocokMotor(
  String query, {
  required String teks,
  required int mulai,
  required int? selesai,
}) {
  final isi = teks.toLowerCase();
  return query.toLowerCase().split(' ').every((kata) {
    if (isi.contains(kata)) return true;
    final tahun = kata.length == 4 ? int.tryParse(kata) : null;
    return tahun != null &&
        tahun >= mulai &&
        tahun <= (selesai ?? DateTime.now().year);
  });
}

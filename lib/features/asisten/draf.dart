import '../../core/database/app_database.dart';

/// Usulan isian form. Tidak pernah ditulis ke database oleh asisten.
class Draf {
  Draf({
    required this.motor,
    required this.isi,
    this.motorIds = const {},
    this.motorTeks = const [],
    this.ada,
  });

  final bool motor;
  final Map<String, String> isi;
  final Set<int> motorIds;
  final List<String> motorTeks;
  final Sparepart? ada; // part dengan kode sama yang sudah tersimpan
}

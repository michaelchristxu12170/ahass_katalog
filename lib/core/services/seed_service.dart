import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Penanda bahwa daftar motor awal sudah pernah dimuat.
Future<File> _penanda() async {
  final dir = await getApplicationSupportDirectory();
  return File(p.join(dir.path, 'seed_motor_v1.done'));
}

Future<bool> seedSudahDimuat() async => (await _penanda()).exists();

Future<void> tandaiSeedDimuat() async {
  await (await _penanda()).create(recursive: true);
}

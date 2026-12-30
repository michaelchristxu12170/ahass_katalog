import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Penanda bahwa sebuah daftar awal sudah pernah dimuat.
Future<File> _penanda(String nama) async {
  final dir = await getApplicationSupportDirectory();
  return File(p.join(dir.path, nama));
}

const _motor = 'seed_motor_v1.done';
const _part = 'seed_part_v1.done';

Future<bool> seedSudahDimuat() async => (await _penanda(_motor)).exists();

Future<void> tandaiSeedDimuat() async {
  await (await _penanda(_motor)).create(recursive: true);
}

Future<bool> seedPartSudahDimuat() async => (await _penanda(_part)).exists();

Future<void> tandaiSeedPartDimuat() async {
  await (await _penanda(_part)).create(recursive: true);
}

import 'package:drift/drift.dart';

import '../../utils/normalize.dart';
import '../app_database.dart';
import '../tables.dart';

part 'backup_dao.g.dart';

@DriftAccessor(tables: [Spareparts, Motors, SparepartMotors])
class BackupDao extends DatabaseAccessor<AppDatabase> with _$BackupDaoMixin {
  BackupDao(super.db);

  Future<
      ({
        List<Sparepart> parts,
        List<Motor> motorList,
        List<SparepartMotor> relasi
      })> readAll() {
    return transaction(() async => (
          parts: await select(spareparts).get(),
          motorList: await select(motors).get(),
          relasi: await select(sparepartMotors).get(),
        ));
  }

  /// Timpa semua data. Jika ada satu baris gagal, seluruhnya dibatalkan.
  Future<void> replaceAll({
    required List<Sparepart> parts,
    required List<Motor> motorList,
    required List<SparepartMotor> relasi,
  }) {
    return transaction(() async {
      await delete(sparepartMotors).go();
      await delete(spareparts).go();
      await delete(motors).go();
      await batch((b) {
        b.insertAll(motors, [for (final m in motorList) m.toCompanion(false)]);
        b.insertAll(spareparts, [
          for (final p in parts)
            p
                .copyWith(kodePart: normalizeKode(p.kodePart))
                .toCompanion(false),
        ]);
        b.insertAll(
            sparepartMotors, [for (final r in relasi) r.toCompanion(false)]);
      });
    });
  }
}

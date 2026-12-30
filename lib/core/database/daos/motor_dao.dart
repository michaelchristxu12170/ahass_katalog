import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'motor_dao.g.dart';

@DriftAccessor(tables: [Motors])
class MotorDao extends DatabaseAccessor<AppDatabase> with _$MotorDaoMixin {
  MotorDao(super.db);

  Stream<List<Motor>> watchAll() => (select(motors)
        ..orderBy([
          (m) => OrderingTerm.asc(m.nama),
          (m) => OrderingTerm.asc(m.tahunMulai),
        ]))
      .watch();

  Future<int> add(MotorsCompanion data) => into(motors).insert(data);

  Future<int> edit(int id, MotorsCompanion data) =>
      (update(motors)..where((m) => m.id.equals(id))).write(data);

  /// Relasi ikut terhapus (CASCADE), sparepart tetap ada.
  Future<int> remove(int id) =>
      (delete(motors)..where((m) => m.id.equals(id))).go();
}

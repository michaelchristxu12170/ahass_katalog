import 'package:drift/drift.dart';

import '../../seed/motor_seed.dart';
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

  /// Baris yang bentrok dengan UNIQUE dilewati. Hasil: jumlah yang masuk.
  Future<int> insertSeed(List<MotorSeed> data) => transaction(() async {
        final sebelum = (await select(motors).get()).length;
        await batch((b) => b.insertAll(
              motors,
              [
                for (final (nama, sub, kode, mulai, selesai) in data)
                  MotorsCompanion.insert(
                    nama: nama,
                    subVarian: Value(sub),
                    kodeModel: Value(kode),
                    tahunMulai: mulai,
                    tahunSelesai: Value(selesai),
                  ),
              ],
              mode: InsertMode.insertOrIgnore,
            ));
        return (await select(motors).get()).length - sebelum;
      });
}

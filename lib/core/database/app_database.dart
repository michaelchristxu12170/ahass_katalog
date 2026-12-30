import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../seed/motor_seed.dart';
import 'daos/backup_dao.dart';
import 'daos/motor_dao.dart';
import 'daos/sparepart_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Spareparts, Motors, SparepartMotors],
  daos: [SparepartDao, MotorDao, BackupDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'ahass'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) => transaction(() async {
      if (from < 2) {
        await m.addColumn(motors, motors.kategori);
        await m.addColumn(motors, motors.fotoFile);
        await _isiKategoriKosong();
      }
    }),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Hanya UPDATE baris berkategori null: cocokkan kode model, lalu nama.
  Future<void> _isiKategoriKosong() async {
    for (final (_, _, kode, _, _, kategori) in daftarMotorAwal) {
      await (update(motors)..where(
            (t) => t.kategori.isNull() & t.kodeModel.upper().equals(kode),
          ))
          .write(MotorsCompanion(kategori: Value(kategori)));
    }
    for (final (nama, _, _, _, _, kategori) in daftarMotorAwal) {
      await (update(motors)..where(
            (t) =>
                t.kategori.isNull() & t.nama.lower().equals(nama.toLowerCase()),
          ))
          .write(MotorsCompanion(kategori: Value(kategori)));
    }
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_dao.dart';

// ignore_for_file: type=lint
mixin _$BackupDaoMixin on DatabaseAccessor<AppDatabase> {
  $SparepartsTable get spareparts => attachedDatabase.spareparts;
  $MotorsTable get motors => attachedDatabase.motors;
  $SparepartMotorsTable get sparepartMotors => attachedDatabase.sparepartMotors;
  BackupDaoManager get managers => BackupDaoManager(this);
}

class BackupDaoManager {
  final _$BackupDaoMixin _db;
  BackupDaoManager(this._db);
  $$SparepartsTableTableManager get spareparts =>
      $$SparepartsTableTableManager(_db.attachedDatabase, _db.spareparts);
  $$MotorsTableTableManager get motors =>
      $$MotorsTableTableManager(_db.attachedDatabase, _db.motors);
  $$SparepartMotorsTableTableManager get sparepartMotors =>
      $$SparepartMotorsTableTableManager(
        _db.attachedDatabase,
        _db.sparepartMotors,
      );
}

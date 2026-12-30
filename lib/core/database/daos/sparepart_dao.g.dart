// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sparepart_dao.dart';

// ignore_for_file: type=lint
mixin _$SparepartDaoMixin on DatabaseAccessor<AppDatabase> {
  $SparepartsTable get spareparts => attachedDatabase.spareparts;
  $MotorsTable get motors => attachedDatabase.motors;
  $SparepartMotorsTable get sparepartMotors => attachedDatabase.sparepartMotors;
  SparepartDaoManager get managers => SparepartDaoManager(this);
}

class SparepartDaoManager {
  final _$SparepartDaoMixin _db;
  SparepartDaoManager(this._db);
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

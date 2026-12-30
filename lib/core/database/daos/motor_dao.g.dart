// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motor_dao.dart';

// ignore_for_file: type=lint
mixin _$MotorDaoMixin on DatabaseAccessor<AppDatabase> {
  $MotorsTable get motors => attachedDatabase.motors;
  MotorDaoManager get managers => MotorDaoManager(this);
}

class MotorDaoManager {
  final _$MotorDaoMixin _db;
  MotorDaoManager(this._db);
  $$MotorsTableTableManager get motors =>
      $$MotorsTableTableManager(_db.attachedDatabase, _db.motors);
}

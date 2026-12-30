// Self-reference pada check() memang pola Drift.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

class Spareparts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kodePart => text().unique()();
  TextColumn get namaResmi => text()();
  TextColumn get namaPasaran => text().nullable()();
  IntColumn get hargaCdn => integer().nullable()();
  IntColumn get hargaJual => integer().nullable()();
  TextColumn get moving => text().check(moving.isIn(const ['fast', 'slow']))();
  TextColumn get catatan => text().nullable()();
  TextColumn get fotoFile => text().nullable()(); // nama file saja
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Motors extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nama => text()();
  TextColumn get subVarian => text().withDefault(const Constant(''))();
  TextColumn get kodeModel => text().withDefault(const Constant(''))();
  IntColumn get tahunMulai => integer()();
  IntColumn get tahunSelesai => integer().nullable()(); // null = sekarang

  // null = belum dikategorikan
  TextColumn get kategori => text().nullable().check(
    kategori.isIn(const ['matic', 'bebek', 'sport']),
  )();
  TextColumn get fotoFile => text().nullable()(); // nama file saja

  @override
  List<Set<Column>> get uniqueKeys => [
    {nama, subVarian, kodeModel, tahunMulai},
  ];
}

@TableIndex(name: 'idx_sparepart_motor_motor', columns: {#motorId})
class SparepartMotors extends Table {
  IntColumn get sparepartId =>
      integer().references(Spareparts, #id, onDelete: KeyAction.cascade)();
  IntColumn get motorId =>
      integer().references(Motors, #id, onDelete: KeyAction.cascade)();

  @override
  String get tableName => 'sparepart_motor';

  @override
  Set<Column> get primaryKey => {sparepartId, motorId};
}

import 'package:drift/drift.dart';

import '../../utils/normalize.dart';
import '../app_database.dart';
import '../tables.dart';

part 'sparepart_dao.g.dart';

@DriftAccessor(tables: [Spareparts, Motors, SparepartMotors])
class SparepartDao extends DatabaseAccessor<AppDatabase>
    with _$SparepartDaoMixin {
  SparepartDao(super.db);

  /// Cari di kode part, nama resmi, dan nama pasaran; bisa difilter per motor.
  Stream<List<Sparepart>> watchAll({String query = '', int? motorId}) {
    final q = select(spareparts)
      ..orderBy([(s) => OrderingTerm.asc(s.namaResmi)]);
    final kata = query.trim();
    if (kata.isNotEmpty) {
      q.where(
        (s) =>
            s.kodePart.like('%${normalizeKode(kata)}%') |
            s.namaResmi.like('%$kata%') |
            s.namaPasaran.like('%$kata%'),
      );
    }
    if (motorId != null) {
      q.where(
        (s) => s.id.isInQuery(
          selectOnly(sparepartMotors)
            ..addColumns([sparepartMotors.sparepartId])
            ..where(sparepartMotors.motorId.equals(motorId)),
        ),
      );
    }
    return q.watch();
  }

  Stream<Sparepart?> watchById(int id) =>
      (select(spareparts)..where((s) => s.id.equals(id))).watchSingleOrNull();

  Stream<List<Motor>> watchMotorsOf(int sparepartId) {
    final q =
        select(motors).join([
            innerJoin(
              sparepartMotors,
              sparepartMotors.motorId.equalsExp(motors.id),
            ),
          ])
          ..where(sparepartMotors.sparepartId.equals(sparepartId))
          ..orderBy([OrderingTerm.asc(motors.nama)]);
    return q.watch().map((rows) => [for (final r in rows) r.readTable(motors)]);
  }

  /// id null = tambah. fotoLama terisi jika file lama harus dihapus
  /// (dilakukan pemanggil setelah method ini sukses).
  Future<({int id, String? fotoLama})> save(
    SparepartsCompanion data, {
    int? id,
    required Set<int> motorIds,
  }) {
    return transaction(() async {
      var row = data.copyWith(updatedAt: Value(DateTime.now()));
      if (row.kodePart.present) {
        row = row.copyWith(kodePart: Value(normalizeKode(row.kodePart.value)));
      }

      String? fotoLama;
      final int targetId;
      if (id == null) {
        targetId = await into(spareparts).insert(row);
      } else {
        final lama = await (select(
          spareparts,
        )..where((s) => s.id.equals(id))).getSingle();
        if (row.fotoFile.present && row.fotoFile.value != lama.fotoFile) {
          fotoLama = lama.fotoFile;
        }
        await (update(spareparts)..where((s) => s.id.equals(id))).write(row);
        targetId = id;
      }

      await (delete(
        sparepartMotors,
      )..where((r) => r.sparepartId.equals(targetId))).go();
      await batch(
        (b) => b.insertAll(sparepartMotors, [
          for (final m in motorIds)
            SparepartMotorsCompanion.insert(sparepartId: targetId, motorId: m),
        ]),
      );
      return (id: targetId, fotoLama: fotoLama);
    });
  }

  /// Mengembalikan nama file foto yang harus dihapus (jika ada).
  Future<String?> remove(int id) {
    return transaction(() async {
      final lama = await (select(
        spareparts,
      )..where((s) => s.id.equals(id))).getSingleOrNull();
      await (delete(spareparts)..where((s) => s.id.equals(id))).go();
      return lama?.fotoFile;
    });
  }
}

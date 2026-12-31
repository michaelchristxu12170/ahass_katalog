import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../database/app_database.dart';
import 'foto_service.dart';
import 'seed_service.dart';

const _app = 'ahass_katalog';
const _versi = 1;

typedef IsiBackup = ({
  DateTime dibuat,
  List<Motor> motors,
  List<Sparepart> parts,
  List<SparepartMotor> relasi,
  Map<String, Uint8List> foto,
});

/// Nama file polos saja, agar restore tidak bisa menulis di luar folder foto.
final _namaAman = RegExp(r'^[A-Za-z0-9_-]+\.jpg$');

/// Melempar [FormatException] jika file bukan backup yang valid.
IsiBackup bacaBackup(String teks) {
  try {
    final j = jsonDecode(teks) as Map<String, dynamic>;
    if (j['app'] != _app) throw const FormatException('Bukan backup AHASS');
    if (j['versi'] != _versi) {
      throw FormatException('Versi backup ${j['versi']} tidak didukung');
    }
    List<T> baris<T>(String kunci, T Function(Map<String, dynamic>) buat) => [
      for (final e in j[kunci] as List) buat(e as Map<String, dynamic>),
    ];
    final motors = baris('motors', Motor.fromJson);
    final parts = baris('spareparts', Sparepart.fromJson);
    final relasi = baris('sparepart_motors', SparepartMotor.fromJson);
    final idMotor = {for (final m in motors) m.id};
    final idPart = {for (final s in parts) s.id};
    if (relasi.any(
      (r) => !idMotor.contains(r.motorId) || !idPart.contains(r.sparepartId),
    )) {
      throw const FormatException('Relasi menunjuk data yang tidak ada');
    }
    final foto = <String, Uint8List>{};
    for (final e in (j['foto'] as Map<String, dynamic>).entries) {
      if (!_namaAman.hasMatch(e.key)) {
        throw const FormatException('Nama file foto tidak valid');
      }
      foto[e.key] = base64Decode(e.value as String);
    }
    return (
      dibuat: DateTime.parse(j['dibuat'] as String),
      motors: motors,
      parts: parts,
      relasi: relasi,
      foto: foto,
    );
  } on FormatException {
    rethrow;
  } catch (e) {
    throw FormatException('Struktur backup rusak: $e');
  }
}

/// [hilang] berisi nama data yang fotonya tidak ditemukan di disk.
Future<({Uint8List bytes, List<String> hilang, String ringkasan})> buatBackup(
  AppDatabase db,
  FotoService foto,
) async {
  final data = await db.backupDao.readAll();
  final isiFoto = <String, String>{};
  final hilang = <String>[];
  Future<void> ambil(String? nama, String pemilik) async {
    if (nama == null) return;
    try {
      isiFoto[nama] = base64Encode(await foto.file(nama).readAsBytes());
    } catch (_) {
      hilang.add(pemilik);
    }
  }

  for (final m in data.motorList) {
    await ambil(m.fotoFile, '${m.nama} ${m.subVarian}'.trim());
  }
  for (final s in data.parts) {
    await ambil(s.fotoFile, s.kodePart);
  }
  final teks = jsonEncode({
    'app': _app,
    'versi': _versi,
    'dibuat': DateTime.now().toIso8601String(),
    'motors': [for (final m in data.motorList) m.toJson()],
    'spareparts': [for (final s in data.parts) s.toJson()],
    'sparepart_motors': [for (final r in data.relasi) r.toJson()],
    'foto': isiFoto,
  });
  return (
    bytes: utf8.encode(teks),
    hilang: hilang,
    ringkasan:
        '${data.motorList.length} motor, ${data.parts.length} sparepart, '
        '${isiFoto.length} foto',
  );
}

/// Menimpa semua data. Foto ditulis dengan nama baru lebih dulu, sehingga
/// foto lama tetap utuh jika transaksi gagal. Hasil: jumlah foto hilang.
Future<int> pulihkanBackup(
  AppDatabase db,
  FotoService foto,
  IsiBackup isi,
) async {
  final lama = await db.backupDao.readAll();
  final baru = <String>[];
  final cap = DateTime.now().microsecondsSinceEpoch;
  var hilang = 0;

  Future<String?> tulis(String? nama) async {
    if (nama == null) return null;
    final bytes = isi.foto[nama];
    if (bytes == null) {
      hilang++;
      return null;
    }
    final namaBaru = 'r_${cap}_${baru.length}.jpg';
    baru.add(namaBaru);
    await foto.file(namaBaru).writeAsBytes(bytes, flush: true);
    return namaBaru;
  }

  try {
    final motors = [
      for (final m in isi.motors)
        m.copyWith(fotoFile: Value(await tulis(m.fotoFile))),
    ];
    final parts = [
      for (final s in isi.parts)
        s.copyWith(fotoFile: Value(await tulis(s.fotoFile))),
    ];
    await db.backupDao.replaceAll(
      parts: parts,
      motorList: motors,
      relasi: isi.relasi,
    );
  } catch (_) {
    for (final nama in baru) {
      await foto.hapus(nama);
    }
    rethrow;
  }

  await tandaiSeedDimuat();
  await tandaiSeedPartDimuat();
  for (final nama in [
    for (final m in lama.motorList) m.fotoFile,
    for (final s in lama.parts) s.fotoFile,
  ]) {
    await foto.hapus(nama);
  }
  return hilang;
}

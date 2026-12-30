import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Dipakai untuk foto motor dan (nanti) sparepart.
class FotoService {
  FotoService(this.dir);

  final Directory dir;

  static Future<FotoService> buat() async {
    final dasar = await getApplicationSupportDirectory();
    final dir = Directory(p.join(dasar.path, 'foto'));
    await dir.create(recursive: true);
    return FotoService(dir);
  }

  File file(String nama) => File(p.join(dir.path, nama));

  /// null jika batal. Hasil berupa JPEG lebar maks 800, kualitas 70.
  Future<Uint8List?> pilih(ImageSource sumber) async {
    // maxWidth di sini hanya pengecilan awal di Android.
    final x = await ImagePicker().pickImage(source: sumber, maxWidth: 1600);
    if (x == null) return null;
    final hasil = await compute(_kompres, await x.readAsBytes());
    if (hasil == null) throw const FormatException('Format tidak didukung');
    return hasil;
  }

  Future<String> simpan(Uint8List bytes) async {
    final nama = 'f_${DateTime.now().microsecondsSinceEpoch}.jpg';
    await file(nama).writeAsBytes(bytes, flush: true);
    return nama;
  }

  Future<void> hapus(String? nama) async {
    if (nama == null) return;
    try {
      await file(nama).delete();
    } on FileSystemException {
      // File sudah tidak ada atau terkunci.
    }
  }
}

Uint8List? _kompres(Uint8List bytes) {
  final asli = img.decodeImage(bytes);
  if (asli == null) return null;
  var hasil = img.bakeOrientation(asli);
  if (hasil.width > 800) hasil = img.copyResize(hasil, width: 800);
  return img.encodeJpg(hasil, quality: 70);
}

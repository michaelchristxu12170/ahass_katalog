import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/services/backup_service.dart';
import '../../core/services/foto_service.dart';

class BackupTiles extends StatefulWidget {
  const BackupTiles({
    super.key,
    required this.db,
    required this.foto,
    required this.setelahRestore,
  });

  final AppDatabase db;
  final FotoService foto;
  final VoidCallback setelahRestore;

  @override
  State<BackupTiles> createState() => _BackupTilesState();
}

class _BackupTilesState extends State<BackupTiles> {
  bool _sibuk = false;

  Future<bool> _dialog(String judul, String isi, {String? aksi}) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(judul),
        content: SingleChildScrollView(child: Text(isi)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(aksi == null ? 'Tutup' : 'Batal'),
          ),
          if (aksi != null)
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(aksi),
            ),
        ],
      ),
    );
    return ya == true;
  }

  Future<void> _jalankan(Future<void> Function() tugas) async {
    setState(() => _sibuk = true);
    try {
      await tugas();
    } catch (e) {
      if (mounted) await _dialog('Gagal', '$e');
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  Future<void> _export() => _jalankan(() async {
    final hasil = await buatBackup(widget.db, widget.foto);
    final w = DateTime.now();
    String d(int n) => n.toString().padLeft(2, '0');
    final tujuan = await FilePicker.saveFile(
      dialogTitle: 'Simpan backup',
      fileName:
          'ahass_backup_${w.year}${d(w.month)}${d(w.day)}_'
          '${d(w.hour)}${d(w.minute)}.json',
      bytes: hasil.bytes,
      mimeType: 'application/json',
    );
    if (tujuan == null || !mounted) return;
    final catatan = hasil.hilang.isEmpty
        ? ''
        : '\n\nFoto tidak ditemukan dan dilewati: ${hasil.hilang.join(', ')}';
    await _dialog('Backup tersimpan', '${hasil.ringkasan}$catatan');
  });

  Future<void> _restore() => _jalankan(() async {
    final file = await FilePicker.pickFile(
      dialogTitle: 'Pilih file backup',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (file == null) return;
    final isi = bacaBackup(utf8.decode(await file.readAsBytes()));
    if (!mounted) return;
    final ya = await _dialog(
      'Timpa semua data?',
      '${file.name}\nDibuat: ${isi.dibuat.toString().substring(0, 16)}\n'
          '${isi.motors.length} motor, ${isi.parts.length} sparepart, '
          '${isi.relasi.length} relasi, ${isi.foto.length} foto\n\n'
          'Data motor, sparepart, dan foto di perangkat ini akan diganti.',
      aksi: 'Timpa',
    );
    if (!ya) return;
    final hilang = await pulihkanBackup(widget.db, widget.foto, isi);
    if (!mounted) return;
    widget.setelahRestore();
    await _dialog(
      'Restore selesai',
      hilang == 0
          ? 'Semua data dipulihkan.'
          : 'Data dipulihkan. $hilang foto tidak ada di backup.',
    );
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_sibuk) const LinearProgressIndicator(),
        ListTile(
          leading: const Icon(Icons.save_alt),
          title: const Text('Backup ke file JSON'),
          subtitle: const Text('Motor, sparepart, relasi, dan foto'),
          enabled: !_sibuk,
          onTap: _export,
        ),
        ListTile(
          leading: const Icon(Icons.restore),
          title: const Text('Restore dari file JSON'),
          subtitle: const Text('Menimpa data di perangkat ini'),
          enabled: !_sibuk,
          onTap: _restore,
        ),
      ],
    );
  }
}

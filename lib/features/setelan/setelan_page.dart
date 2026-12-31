import '../asisten/pengaturan_asisten.dart';
import '../asisten/asisten.dart';

import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/seed/motor_seed.dart';
import '../../core/seed/sparepart_seed.dart';
import '../../core/services/foto_service.dart';
import '../../core/services/seed_service.dart';
import 'backup_tiles.dart';

class SetelanPage extends StatefulWidget {
  const SetelanPage({super.key, required this.db, required this.foto});

  final AppDatabase db;
  final FotoService foto;

  @override
  State<SetelanPage> createState() => _SetelanPageState();
}

class _SetelanPageState extends State<SetelanPage> {
  int _restore = 0; // memaksa tombol seed membaca ulang penanda

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [TombolAsisten(layar: 'Setelan')],
        title: const Text('Setelan'),
      ),
      body: ListView(
        children: [
          BackupTiles(
            db: widget.db,
            foto: widget.foto,
            setelahRestore: () => setState(() => _restore++),
          ),
          const Divider(),
          const PengaturanAsisten(),
          const Divider(),
          _TombolSeed(
            key: ValueKey('motor$_restore'),
            judul: 'Muat Daftar Motor Awal',
            keterangan: '${daftarMotorAwal.length} motor, hanya bisa sekali',
            satuan: 'motor',
            sudahDimuat: seedSudahDimuat,
            tandai: tandaiSeedDimuat,
            muat: () => widget.db.motorDao.insertSeed(daftarMotorAwal),
          ),
          _TombolSeed(
            key: ValueKey('part$_restore'),
            judul: 'Muat Sparepart Fast Moving Awal',
            keterangan:
                '${daftarSparepartAwal.length} part tanpa harga, hanya bisa '
                'sekali. Muat motor dulu agar relasinya terisi.',
            satuan: 'sparepart',
            sudahDimuat: seedPartSudahDimuat,
            tandai: tandaiSeedPartDimuat,
            muat: () => widget.db.sparepartDao.insertSeed(daftarSparepartAwal),
          ),
        ],
      ),
    );
  }
}

class _TombolSeed extends StatefulWidget {
  const _TombolSeed({
    super.key,
    required this.judul,
    required this.keterangan,
    required this.satuan,
    required this.sudahDimuat,
    required this.tandai,
    required this.muat,
  });

  final String judul;
  final String keterangan;
  final String satuan;
  final Future<bool> Function() sudahDimuat;
  final Future<void> Function() tandai;
  final Future<int> Function() muat;

  @override
  State<_TombolSeed> createState() => _TombolSeedState();
}

class _TombolSeedState extends State<_TombolSeed> {
  bool? _sudah; // null = sedang memeriksa / memuat

  @override
  void initState() {
    super.initState();
    _periksa();
  }

  Future<void> _periksa() async {
    final sudah = await widget.sudahDimuat();
    if (mounted) setState(() => _sudah = sudah);
  }

  Future<void> _muat() async {
    setState(() => _sudah = null);
    var berhasil = false;
    String pesan;
    try {
      final jumlah = await widget.muat();
      await widget.tandai();
      berhasil = true;
      pesan = '$jumlah ${widget.satuan} ditambahkan';
    } catch (e) {
      pesan = 'Gagal memuat: $e';
    }
    if (!mounted) return;
    setState(() => _sudah = berhasil);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.playlist_add),
      title: Text(widget.judul),
      subtitle: Text(
        _sudah == true ? 'Sudah pernah dimuat' : widget.keterangan,
      ),
      enabled: _sudah == false,
      onTap: _muat,
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../core/database/daos/motor_dao.dart';
import '../../core/seed/motor_seed.dart';
import '../../core/services/seed_service.dart';

class SetelanPage extends StatefulWidget {
  const SetelanPage({super.key, required this.dao});

  final MotorDao dao;

  @override
  State<SetelanPage> createState() => _SetelanPageState();
}

class _SetelanPageState extends State<SetelanPage> {
  bool? _sudah; // null = sedang memeriksa / memuat

  @override
  void initState() {
    super.initState();
    _periksa();
  }

  Future<void> _periksa() async {
    final sudah = await seedSudahDimuat();
    if (mounted) setState(() => _sudah = sudah);
  }

  Future<void> _muat() async {
    setState(() => _sudah = null);
    var berhasil = false;
    String pesan;
    try {
      final jumlah = await widget.dao.insertSeed(daftarMotorAwal);
      await tandaiSeedDimuat();
      berhasil = true;
      pesan = '$jumlah motor ditambahkan';
    } catch (e) {
      pesan = 'Gagal memuat: $e';
    }
    if (!mounted) return;
    setState(() => _sudah = berhasil);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setelan')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.playlist_add),
            title: const Text('Muat Daftar Motor Awal'),
            subtitle: Text(
              _sudah == true
                  ? 'Sudah pernah dimuat'
                  : '${daftarMotorAwal.length} motor, hanya bisa sekali',
            ),
            enabled: _sudah == false,
            onTap: _muat,
          ),
        ],
      ),
    );
  }
}

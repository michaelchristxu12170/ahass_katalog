import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/motor_dao.dart';
import 'motor_form_page.dart';

class MotorPage extends StatefulWidget {
  const MotorPage({super.key, required this.dao});

  final MotorDao dao;

  @override
  State<MotorPage> createState() => _MotorPageState();
}

class _MotorPageState extends State<MotorPage> {
  late final Stream<List<Motor>> _motors = widget.dao.watchAll();

  void _bukaForm([Motor? motor]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MotorFormPage(dao: widget.dao, motor: motor),
      ),
    );
  }

  Future<void> _hapus(Motor motor) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus ${motor.nama} ${motor.subVarian}?'),
        content: const Text(
          'Hubungan dengan sparepart akan diputus. Sparepart tidak ikut terhapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ya == true) await widget.dao.remove(motor.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Motor')),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaForm,
        tooltip: 'Tambah motor',
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Motor>>(
        stream: _motors,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat: ${snapshot.error}'));
          }
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (data.isEmpty) {
            return const Center(child: Text('Belum ada data motor'));
          }
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 88), // ruang untuk FAB
            itemCount: data.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final m = data[i];
              final info = [
                if (m.kodeModel.isNotEmpty) m.kodeModel,
                '${m.tahunMulai} - ${m.tahunSelesai ?? 'sekarang'}',
              ].join(' • ');
              return ListTile(
                title: Text('${m.nama} ${m.subVarian}'.trim()),
                subtitle: Text(info),
                onTap: () => _bukaForm(m),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Hapus',
                  onPressed: () => _hapus(m),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import '../asisten/asisten.dart';

import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/motor_dao.dart';
import '../../core/services/foto_service.dart';
import 'foto_motor.dart';
import 'motor_filter.dart';
import 'motor_form_page.dart';

class MotorPage extends StatefulWidget {
  const MotorPage({super.key, required this.dao, required this.foto});

  final MotorDao dao;
  final FotoService foto;

  @override
  State<MotorPage> createState() => _MotorPageState();
}

class _MotorPageState extends State<MotorPage> {
  late final Stream<List<Motor>> _motors = widget.dao.watchAll();

  String _cari = '';
  String? _kategori; // null = semua
  bool? _produksi; // null = semua status

  void _bukaForm([Motor? motor]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            MotorFormPage(dao: widget.dao, foto: widget.foto, motor: motor),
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
    if (ya != true) return;
    await widget.dao.remove(motor.id);
    await widget.foto.hapus(motor.fotoFile);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [TombolAsisten(layar: 'Motor')],
        title: const Text('Motor'),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'fab_motor',
        onPressed: _bukaForm,
        tooltip: 'Tambah motor',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari nama, sub-varian, kode, tahun',
                prefixIcon: Icon(Icons.search),
                isDense: true,
              ),
              onChanged: (v) => setState(() => _cari = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: [
                for (final (label, nilai) in const [
                  ('Semua', null),
                  ('Matic', 'matic'),
                  ('Bebek', 'bebek'),
                  ('Sport', 'sport'),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _kategori == nilai,
                    onSelected: (_) => setState(() => _kategori = nilai),
                  ),
                for (final (label, nilai) in const [
                  ('Masih produksi', true),
                  ('Berhenti', false),
                ])
                  FilterChip(
                    label: Text(label),
                    selected: _produksi == nilai,
                    onSelected: (on) =>
                        setState(() => _produksi = on ? nilai : null),
                  ),
              ],
            ),
          ),
          Expanded(child: _daftar()),
        ],
      ),
    );
  }

  Widget _daftar() {
    return StreamBuilder<List<Motor>>(
      stream: _motors,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Gagal memuat: ${snapshot.error}'));
        }
        final semua = snapshot.data;
        if (semua == null) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = [
          for (final m in semua)
            if ((_kategori == null || m.kategori == _kategori) &&
                (_produksi == null || (m.tahunSelesai == null) == _produksi) &&
                cocokMotor(
                  _cari,
                  teks: '${m.nama} ${m.subVarian} ${m.kodeModel}',
                  mulai: m.tahunMulai,
                  selesai: m.tahunSelesai,
                ))
              m,
        ];
        if (data.isEmpty) {
          return Center(
            child: Text(
              semua.isEmpty
                  ? 'Belum ada data motor'
                  : 'Tidak ada motor yang cocok',
            ),
          );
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
              leading: FotoMotor(
                file: m.fotoFile == null ? null : widget.foto.file(m.fotoFile!),
                kategori: m.kategori,
              ),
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
    );
  }
}

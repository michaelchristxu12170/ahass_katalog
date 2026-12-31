import '../asisten/asisten.dart';

import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/services/foto_service.dart';
import '../../core/utils/rupiah.dart';
import 'katalog_widgets.dart';
import 'sparepart_form_page.dart';

class KatalogPage extends StatefulWidget {
  const KatalogPage({super.key, required this.db, required this.foto});

  final AppDatabase db;
  final FotoService foto;

  @override
  State<KatalogPage> createState() => _KatalogPageState();
}

class _KatalogPageState extends State<KatalogPage> {
  String _cari = '';
  String? _moving; // null = semua
  Motor? _motor;
  late Stream<List<Sparepart>> _parts = _buatStream();

  Stream<List<Sparepart>> _buatStream() =>
      widget.db.sparepartDao.watchAll(query: _cari, motorId: _motor?.id);

  Future<void> _filterMotor() async {
    final motors = await widget.db.motorDao.watchAll().first;
    if (!mounted) return;
    final hasil = await pilihMotor(context, motors, satu: true);
    if (hasil == null || !mounted) return;
    setState(() {
      _motor = motors.firstWhere((m) => m.id == hasil.first);
      _parts = _buatStream();
    });
  }

  void _bukaForm([Sparepart? part]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            SparepartFormPage(db: widget.db, foto: widget.foto, part: part),
      ),
    );
  }

  Future<void> _hapus(Sparepart part) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus sparepart?'),
        content: Text('${part.kodePart}\n${part.namaResmi}'),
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
    final fileFoto = await widget.db.sparepartDao.remove(part.id);
    await widget.foto.hapus(fileFoto);
  }

  Widget _kartu(Sparepart s) {
    return ListTile(
      leading: FotoPart(
        file: s.fotoFile == null ? null : widget.foto.file(s.fotoFile!),
      ),
      title: Text(s.namaResmi),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text([s.kodePart, ?s.namaPasaran].join(' • ')),
          Text('CDN ${rupiah(s.hargaCdn)} • Jual ${rupiah(s.hargaJual)}'),
          Text('Selisih ${teksSelisih(s.hargaCdn, s.hargaJual)}'),
          Text(
            s.moving == 'fast' ? 'FAST MOVING' : 'SLOW MOVING',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: s.moving == 'fast'
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
          ),
        ],
      ),
      onTap: () => _bukaForm(s),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Salin kode part',
            onPressed: () => salinKode(context, s.kodePart),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Hapus',
            onPressed: () => _hapus(s),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [TombolAsisten(layar: 'Katalog')],
        title: const Text('Katalog'),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'fab_katalog',
        onPressed: _bukaForm,
        tooltip: 'Tambah sparepart',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari kode, nama resmi, nama pasaran',
                prefixIcon: Icon(Icons.search),
                isDense: true,
              ),
              onChanged: (v) => setState(() {
                _cari = v;
                _parts = _buatStream();
              }),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final (label, nilai) in const [
                ('Semua', null),
                ('Fast', 'fast'),
                ('Slow', 'slow'),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: _moving == nilai,
                  onSelected: (_) => setState(() => _moving = nilai),
                ),
              InputChip(
                label: Text(
                  _motor == null
                      ? 'Semua motor'
                      : '${_motor!.nama} ${_motor!.kodeModel}',
                ),
                onPressed: _filterMotor,
                onDeleted: _motor == null
                    ? null
                    : () => setState(() {
                        _motor = null;
                        _parts = _buatStream();
                      }),
              ),
            ],
          ),
          Expanded(
            child: StreamBuilder<List<Sparepart>>(
              stream: _parts,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Gagal memuat: ${snapshot.error}'));
                }
                final semua = snapshot.data;
                if (semua == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                final data = [
                  for (final s in semua)
                    if (_moving == null || s.moving == _moving) s,
                ];
                if (data.isEmpty) {
                  final difilter =
                      _cari.isNotEmpty || _moving != null || _motor != null;
                  return Center(
                    child: Text(
                      difilter
                          ? 'Tidak ada sparepart yang cocok'
                          : 'Belum ada sparepart',
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: data.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, i) => _kartu(data[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

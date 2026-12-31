import '../asisten/asisten.dart';
import '../asisten/draf.dart';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/services/foto_service.dart';
import '../../core/utils/rupiah.dart';
import 'katalog_widgets.dart';

class SparepartFormPage extends StatefulWidget {
  const SparepartFormPage({
    super.key,
    required this.db,
    required this.foto,
    this.part,
    this.draf,
  });

  final AppDatabase db;
  final FotoService foto;
  final Sparepart? part; // null = tambah

  final Draf? draf; // isian awal dari asisten (hanya saat tambah)

  @override
  State<SparepartFormPage> createState() => _SparepartFormPageState();
}

class _SparepartFormPageState extends State<SparepartFormPage> {
  final _form = GlobalKey<FormState>();
  late final _kode = TextEditingController(
    text: widget.part?.kodePart ?? widget.draf?.isi['kode_part'],
  );
  late final _resmi = TextEditingController(
    text: widget.part?.namaResmi ?? widget.draf?.isi['nama_resmi'],
  );
  late final _pasaran = TextEditingController(
    text: widget.part?.namaPasaran ?? widget.draf?.isi['nama_pasaran'],
  );
  late final _cdn = TextEditingController(
    text: widget.part?.hargaCdn?.toString() ?? widget.draf?.isi['harga_cdn'],
  );
  late final _jual = TextEditingController(
    text: widget.part?.hargaJual?.toString() ?? widget.draf?.isi['harga_jual'],
  );
  late final _catatan = TextEditingController(
    text: widget.part?.catatan ?? widget.draf?.isi['catatan'],
  );
  late String? _moving = widget.part?.moving ?? widget.draf?.isi['moving'];
  late String? _fotoLama = widget.part?.fotoFile; // null jika dihapus user
  Uint8List? _fotoBaru;
  List<Motor>? _motors; // null = relasi belum termuat
  Set<int> _motorIds = {};
  bool _sibuk = false;

  @override
  void initState() {
    super.initState();
    _muatMotor();
  }

  Future<void> _muatMotor() async {
    final motors = await widget.db.motorDao.watchAll().first;
    final part = widget.part;
    final terhubung = part == null
        ? <Motor>[]
        : await widget.db.sparepartDao.watchMotorsOf(part.id).first;
    if (!mounted) return;
    setState(() {
      _motors = motors;
      _motorIds = {for (final m in terhubung) m.id, ...?widget.draf?.motorIds};
    });
  }

  @override
  void dispose() {
    for (final c in [_kode, _resmi, _pasaran, _cdn, _jual, _catatan]) {
      c.dispose();
    }
    super.dispose();
  }

  void _info(String pesan) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesan)));

  Future<void> _pilihFoto(ImageSource sumber) async {
    setState(() => _sibuk = true);
    try {
      final hasil = await widget.foto.pilih(sumber);
      if (mounted && hasil != null) setState(() => _fotoBaru = hasil);
    } catch (e) {
      if (mounted) _info('Gagal mengambil foto: $e');
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  String? _opsional(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _simpan() async {
    // _motors null: menyimpan sekarang akan menghapus relasi lama.
    if (_sibuk || _motors == null || !_form.currentState!.validate()) return;
    if (_moving == null) return _info('Pilih Fast atau Slow Moving');
    setState(() => _sibuk = true);
    String? fileBaru;
    try {
      if (_fotoBaru != null) fileBaru = await widget.foto.simpan(_fotoBaru!);
      final hasil = await widget.db.sparepartDao.save(
        SparepartsCompanion(
          kodePart: Value(_kode.text),
          namaResmi: Value(_resmi.text.trim()),
          namaPasaran: Value(_opsional(_pasaran)),
          hargaCdn: Value(int.tryParse(_cdn.text)),
          hargaJual: Value(int.tryParse(_jual.text)),
          moving: Value(_moving!),
          catatan: Value(_opsional(_catatan)),
          fotoFile: Value(fileBaru ?? _fotoLama),
        ),
        id: widget.part?.id,
        motorIds: _motorIds,
      );
      await widget.foto.hapus(hasil.fotoLama);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      await widget.foto.hapus(fileBaru);
      if (!mounted) return;
      setState(() => _sibuk = false);
      _info(
        e.toString().contains('UNIQUE')
            ? 'Kode part sudah ada'
            : 'Gagal menyimpan: $e',
      );
    }
  }

  Widget _input(
    TextEditingController c,
    String label, {
    bool wajib = false,
    bool angka = false,
    int baris = 1,
    Widget? akhiran,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(labelText: label, suffixIcon: akhiran),
        minLines: 1,
        maxLines: baris,
        keyboardType: angka ? TextInputType.number : null,
        inputFormatters: angka
            ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(12),
              ]
            : null,
        onChanged: angka ? (_) => setState(() {}) : null,
        validator: wajib
            ? (v) => (v ?? '').trim().isEmpty ? 'Wajib diisi' : null
            : null,
      ),
    );
  }

  Widget _bagianFoto() {
    final lama = _fotoLama;
    return Column(
      children: [
        _fotoBaru != null
            ? Image.memory(_fotoBaru!, height: 180)
            : FotoPart(
                file: lama == null ? null : widget.foto.file(lama),
                ukuran: 180,
              ),
        if (_sibuk) const LinearProgressIndicator(),
        Wrap(
          children: [
            TextButton.icon(
              onPressed: _sibuk ? null : () => _pilihFoto(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: const Text('Pilih foto'),
            ),
            if (ImagePicker().supportsImageSource(ImageSource.camera))
              TextButton.icon(
                onPressed: _sibuk ? null : () => _pilihFoto(ImageSource.camera),
                icon: const Icon(Icons.photo_camera),
                label: const Text('Kamera'),
              ),
            if (_fotoBaru != null || lama != null)
              TextButton.icon(
                onPressed: _sibuk
                    ? null
                    : () => setState(() {
                        _fotoBaru = null;
                        _fotoLama = null;
                      }),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus foto'),
              ),
          ],
        ),
      ],
    );
  }

  Widget _bagianMotor() {
    final motors = _motors;
    if (motors == null) return const LinearProgressIndicator();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: () async {
            final hasil = await pilihMotor(
              context,
              motors,
              terpilih: _motorIds,
            );
            if (hasil != null && mounted) setState(() => _motorIds = hasil);
          },
          icon: const Icon(Icons.two_wheeler),
          label: Text('Motor yang cocok (${_motorIds.length})'),
        ),
        Wrap(
          spacing: 8,
          children: [
            for (final m in motors)
              if (_motorIds.contains(m.id))
                InputChip(
                  label: Text(labelMotor(m)),
                  onDeleted: () => setState(() => _motorIds.remove(m.id)),
                ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TombolAsisten(
            layar: 'Form Sparepart',
            isi: () =>
                'kode: ${_kode.text}, nama resmi: ${_resmi.text}, pasaran: ${_pasaran.text}, CDN: ${_cdn.text}, jual: ${_jual.text}, moving: $_moving, catatan: ${_catatan.text}, id motor: $_motorIds',
          ),
        ],
        title: Text(widget.part == null ? 'Tambah Part' : 'Edit Part'),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _bagianFoto(),
                const SizedBox(height: 16),
                _input(
                  _kode,
                  'Kode part',
                  wajib: true,
                  akhiran: IconButton(
                    icon: const Icon(Icons.copy),
                    tooltip: 'Salin kode part',
                    onPressed: () =>
                        salinKode(context, _kode.text.trim().toUpperCase()),
                  ),
                ),
                _input(_resmi, 'Nama resmi', wajib: true),
                _input(_pasaran, 'Nama pasaran (opsional)'),
                _input(_cdn, 'Harga CDN DMS (Rp)', angka: true),
                _input(_jual, 'Harga jual bengkel (Rp)', angka: true),
                Text(
                  'Selisih: ${teksSelisih(int.tryParse(_cdn.text), int.tryParse(_jual.text))}',
                ),
                const SizedBox(height: 16),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'fast', label: Text('Fast Moving')),
                    ButtonSegment(value: 'slow', label: Text('Slow Moving')),
                  ],
                  selected: {?_moving},
                  emptySelectionAllowed: true,
                  onSelectionChanged: (s) =>
                      setState(() => _moving = s.firstOrNull),
                ),
                const SizedBox(height: 16),
                _input(_catatan, 'Catatan (opsional)', baris: 3),
                _bagianMotor(),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _sibuk || _motors == null ? null : _simpan,
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

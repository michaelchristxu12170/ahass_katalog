import '../asisten/asisten.dart';
import '../asisten/draf.dart';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/motor_dao.dart';
import '../../core/services/foto_service.dart';
import 'foto_motor.dart';

class MotorFormPage extends StatefulWidget {
  const MotorFormPage({
    super.key,
    required this.dao,
    required this.foto,
    this.motor,
    this.draf,
  });

  final MotorDao dao;
  final FotoService foto;
  final Motor? motor; // null = tambah

  final Draf? draf; // isian awal dari asisten (hanya saat tambah)

  @override
  State<MotorFormPage> createState() => _MotorFormPageState();
}

class _MotorFormPageState extends State<MotorFormPage> {
  final _form = GlobalKey<FormState>();
  late final _nama = TextEditingController(
    text: widget.motor?.nama ?? widget.draf?.isi['nama'],
  );
  late final _sub = TextEditingController(
    text: widget.motor?.subVarian ?? widget.draf?.isi['sub_varian'],
  );
  late final _kode = TextEditingController(
    text: widget.motor?.kodeModel ?? widget.draf?.isi['kode_model'],
  );
  late final _mulai = TextEditingController(
    text:
        widget.motor?.tahunMulai.toString() ?? widget.draf?.isi['tahun_mulai'],
  );
  late final _selesai = TextEditingController(
    text:
        widget.motor?.tahunSelesai?.toString() ??
        widget.draf?.isi['tahun_selesai'],
  );
  bool _menyimpan = false;
  late String? _kategori =
      widget.motor?.kategori ?? widget.draf?.isi['kategori'];
  late String? _fotoLama = widget.motor?.fotoFile; // null jika dihapus user
  Uint8List? _fotoBaru;
  bool _memproses = false;

  void _info(String pesan) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesan)));

  Future<void> _pilihFoto(ImageSource sumber) async {
    setState(() => _memproses = true);
    try {
      final hasil = await widget.foto.pilih(sumber);
      if (mounted && hasil != null) setState(() => _fotoBaru = hasil);
    } catch (e) {
      if (mounted) _info('Gagal mengambil foto: $e');
    } finally {
      if (mounted) setState(() => _memproses = false);
    }
  }

  @override
  void dispose() {
    for (final c in [_nama, _sub, _kode, _mulai, _selesai]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _cekTahun(String? v, {required bool wajib}) {
    final teks = v ?? '';
    if (teks.isEmpty) return wajib ? 'Wajib diisi' : null;
    final tahun = int.tryParse(teks);
    if (tahun == null || tahun < 1900 || tahun > 2100) {
      return 'Tahun tidak valid';
    }
    return null;
  }

  Future<void> _simpan() async {
    if (_menyimpan || _memproses || !_form.currentState!.validate()) return;
    if (_kategori == null) return _info('Pilih kategori');
    setState(() => _menyimpan = true);
    String? fileBaru;
    try {
      if (_fotoBaru != null) fileBaru = await widget.foto.simpan(_fotoBaru!);
      final data = MotorsCompanion(
        kategori: Value(_kategori),
        fotoFile: Value(fileBaru ?? _fotoLama),
        nama: Value(_nama.text.trim()),
        subVarian: Value(_sub.text.trim()),
        kodeModel: Value(_kode.text.trim()),
        tahunMulai: Value(int.parse(_mulai.text)),
        tahunSelesai: Value(int.tryParse(_selesai.text)),
      );
      final motor = widget.motor;
      if (motor == null) {
        await widget.dao.add(data);
      } else {
        await widget.dao.edit(motor.id, data);
      }
      final lama = motor?.fotoFile;
      if (lama != data.fotoFile.value) await widget.foto.hapus(lama);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      await widget.foto.hapus(fileBaru);
      if (!mounted) return;
      setState(() => _menyimpan = false);
      final pesan = e.toString().contains('UNIQUE')
          ? 'Motor dengan data yang sama sudah ada'
          : 'Gagal menyimpan: $e';
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesan)));
    }
  }

  Widget _input(
    TextEditingController c,
    String label, {
    bool angka = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(labelText: label),
        keyboardType: angka ? TextInputType.number : TextInputType.text,
        textInputAction: TextInputAction.next,
        inputFormatters: angka
            ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
              ]
            : null,
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TombolAsisten(
            layar: 'Form Motor',
            isi: () =>
                'nama: ${_nama.text}, sub: ${_sub.text}, kode: ${_kode.text}, tahun: ${_mulai.text}-${_selesai.text}, kategori: $_kategori',
          ),
        ],
        title: Text(widget.motor == null ? 'Tambah Motor' : 'Edit Motor'),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: _fotoBaru != null
                      ? Image.memory(_fotoBaru!, height: 180)
                      : FotoMotor(
                          file: _fotoLama == null
                              ? null
                              : widget.foto.file(_fotoLama!),
                          kategori: _kategori,
                          ukuran: 180,
                        ),
                ),
                if (_memproses) const LinearProgressIndicator(),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: _memproses || _menyimpan
                          ? null
                          : () => _pilihFoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Pilih foto'),
                    ),
                    if (ImagePicker().supportsImageSource(ImageSource.camera))
                      TextButton.icon(
                        onPressed: _memproses || _menyimpan
                            ? null
                            : () => _pilihFoto(ImageSource.camera),
                        icon: const Icon(Icons.photo_camera),
                        label: const Text('Kamera'),
                      ),
                    if (_fotoBaru != null || _fotoLama != null)
                      TextButton.icon(
                        onPressed: _menyimpan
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
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'matic', label: Text('Matic')),
                    ButtonSegment(value: 'bebek', label: Text('Bebek')),
                    ButtonSegment(value: 'sport', label: Text('Sport')),
                  ],
                  selected: {?_kategori},
                  emptySelectionAllowed: true,
                  onSelectionChanged: (s) =>
                      setState(() => _kategori = s.firstOrNull),
                ),
                const SizedBox(height: 16),
                _input(
                  _nama,
                  'Nama (contoh: BeAT)',
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
                ),
                _input(_sub, 'Sub-varian (opsional)'),
                _input(_kode, 'Kode model (opsional, contoh: K81)'),
                _input(
                  _mulai,
                  'Tahun mulai',
                  angka: true,
                  validator: (v) => _cekTahun(v, wajib: true),
                ),
                _input(
                  _selesai,
                  'Tahun selesai (kosong = sekarang)',
                  angka: true,
                  validator: (v) {
                    final salah = _cekTahun(v, wajib: false);
                    if (salah != null) return salah;
                    final akhir = int.tryParse(v ?? '');
                    final awal = int.tryParse(_mulai.text);
                    if (akhir != null && awal != null && akhir < awal) {
                      return 'Tidak boleh sebelum tahun mulai';
                    }
                    return null;
                  },
                ),
                FilledButton(
                  onPressed: _menyimpan ? null : _simpan,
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

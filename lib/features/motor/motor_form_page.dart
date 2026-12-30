import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/motor_dao.dart';

class MotorFormPage extends StatefulWidget {
  const MotorFormPage({super.key, required this.dao, this.motor});

  final MotorDao dao;
  final Motor? motor; // null = tambah

  @override
  State<MotorFormPage> createState() => _MotorFormPageState();
}

class _MotorFormPageState extends State<MotorFormPage> {
  final _form = GlobalKey<FormState>();
  late final _nama = TextEditingController(text: widget.motor?.nama);
  late final _sub = TextEditingController(text: widget.motor?.subVarian);
  late final _kode = TextEditingController(text: widget.motor?.kodeModel);
  late final _mulai =
      TextEditingController(text: widget.motor?.tahunMulai.toString());
  late final _selesai =
      TextEditingController(text: widget.motor?.tahunSelesai?.toString());
  bool _menyimpan = false;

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
    if (tahun == null || tahun < 1900 || tahun > 2100) return 'Tahun tidak valid';
    return null;
  }

  Future<void> _simpan() async {
    if (_menyimpan || !_form.currentState!.validate()) return;
    setState(() => _menyimpan = true);
    final data = MotorsCompanion(
      nama: Value(_nama.text.trim()),
      subVarian: Value(_sub.text.trim()),
      kodeModel: Value(_kode.text.trim()),
      tahunMulai: Value(int.parse(_mulai.text)),
      tahunSelesai: Value(int.tryParse(_selesai.text)),
    );
    try {
      final motor = widget.motor;
      if (motor == null) {
        await widget.dao.add(data);
      } else {
        await widget.dao.edit(motor.id, data);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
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
                _input(_nama, 'Nama (contoh: BeAT)',
                    validator: (v) =>
                        (v ?? '').trim().isEmpty ? 'Wajib diisi' : null),
                _input(_sub, 'Sub-varian (opsional)'),
                _input(_kode, 'Kode model (opsional, contoh: K81)'),
                _input(_mulai, 'Tahun mulai',
                    angka: true,
                    validator: (v) => _cekTahun(v, wajib: true)),
                _input(_selesai, 'Tahun selesai (kosong = sekarang)',
                    angka: true, validator: (v) {
                  final salah = _cekTahun(v, wajib: false);
                  if (salah != null) return salah;
                  final akhir = int.tryParse(v ?? '');
                  final awal = int.tryParse(_mulai.text);
                  if (akhir != null && awal != null && akhir < awal) {
                    return 'Tidak boleh sebelum tahun mulai';
                  }
                  return null;
                }),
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

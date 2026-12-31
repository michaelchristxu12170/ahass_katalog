import 'package:material_ui/material_ui.dart';

import 'asisten.dart';

class PengaturanAsisten extends StatefulWidget {
  const PengaturanAsisten({super.key});

  @override
  State<PengaturanAsisten> createState() => _PengaturanAsistenState();
}

class _PengaturanAsistenState extends State<PengaturanAsisten> {
  final _key = TextEditingController();
  final _model = TextEditingController(text: modelDefault);

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    final key = await simpananAman.read(key: 'gemini_key');
    final model = await simpananAman.read(key: 'gemini_model');
    if (!mounted) return;
    _key.text = key ?? '';
    _model.text = model ?? modelDefault;
  }

  @override
  void dispose() {
    _key.dispose();
    _model.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final model = _model.text.trim();
    await simpananAman.write(key: 'gemini_key', value: _key.text.trim());
    await simpananAman.write(
      key: 'gemini_model',
      value: model.isEmpty ? modelDefault : model,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Pengaturan AI disimpan')));
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _key,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'API key Gemini'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _model,
          decoration: const InputDecoration(labelText: 'Nama model'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(onPressed: _simpan, child: const Text('Simpan')),
      ],
    ),
  );
}

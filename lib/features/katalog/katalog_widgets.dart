import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart';
import '../motor/motor_filter.dart';

Future<void> salinKode(BuildContext context, String kode) async {
  await Clipboard.setData(ClipboardData(text: kode));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$kode disalin')));
}

String labelMotor(Motor m) =>
    '${m.nama} ${m.subVarian} ${m.kodeModel} (${m.tahunMulai}-${m.tahunSelesai ?? 'kini'})';

class FotoPart extends StatelessWidget {
  const FotoPart({super.key, this.file, this.ukuran = 56});

  final File? file;
  final double ukuran;

  @override
  Widget build(BuildContext context) {
    final ikon = SizedBox.square(
      dimension: ukuran,
      child: Icon(Icons.settings_suggest, size: ukuran * 0.6),
    );
    final f = file;
    if (f == null) return ikon;
    return Image.file(
      f,
      width: ukuran,
      height: ukuran,
      fit: BoxFit.cover,
      cacheWidth: (ukuran * MediaQuery.devicePixelRatioOf(context)).round(),
      errorBuilder: (_, _, _) => ikon,
    );
  }
}

/// null jika batal. Mode [satu]: ketuk langsung memilih satu motor.
Future<Set<int>?> pilihMotor(
  BuildContext context,
  List<Motor> motors, {
  Set<int> terpilih = const {},
  bool satu = false,
}) {
  final pilihan = {...terpilih};
  var cari = '';
  return showDialog<Set<int>>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        final data = [
          for (final m in motors)
            if (cocokMotor(
              cari,
              teks: '${m.nama} ${m.subVarian} ${m.kodeModel}',
              mulai: m.tahunMulai,
              selesai: m.tahunSelesai,
            ))
              m,
        ];
        return AlertDialog(
          title: Text(satu ? 'Filter motor' : 'Motor yang cocok'),
          content: SizedBox(
            width: double.maxFinite,
            height: 420,
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari motor',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (v) => setState(() => cari = v),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, i) {
                      final m = data[i];
                      if (satu) {
                        return ListTile(
                          title: Text(labelMotor(m)),
                          onTap: () => Navigator.pop(context, {m.id}),
                        );
                      }
                      return CheckboxListTile(
                        title: Text(labelMotor(m)),
                        value: pilihan.contains(m.id),
                        onChanged: (on) => setState(
                          () => on == true
                              ? pilihan.add(m.id)
                              : pilihan.remove(m.id),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            if (!satu)
              FilledButton(
                onPressed: () => Navigator.pop(context, pilihan),
                child: const Text('Pilih'),
              ),
          ],
        );
      },
    ),
  );
}

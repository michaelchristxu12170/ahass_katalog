import 'dart:io';

import 'package:material_ui/material_ui.dart';

class FotoMotor extends StatelessWidget {
  const FotoMotor({super.key, this.file, this.kategori, this.ukuran = 56});

  final File? file;
  final String? kategori;
  final double ukuran;

  @override
  Widget build(BuildContext context) {
    final ikon = SizedBox.square(
      dimension: ukuran,
      child: Icon(switch (kategori) {
        'matic' => Icons.moped,
        'bebek' => Icons.two_wheeler,
        'sport' => Icons.sports_motorsports,
        _ => Icons.help_outline,
      }, size: ukuran * 0.6),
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

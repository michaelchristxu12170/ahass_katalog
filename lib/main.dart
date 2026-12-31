import 'features/asisten/asisten.dart';

import 'package:material_ui/material_ui.dart';

import 'app/home_shell.dart';
import 'app/theme.dart';
import 'core/database/app_database.dart';
import 'core/services/foto_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final foto = await FotoService.buat();
  runApp(AhassApp(db: asistenDb = AppDatabase(), foto: foto));
}

class AhassApp extends StatelessWidget {
  const AhassApp({super.key, required this.db, required this.foto});

  final AppDatabase db;
  final FotoService foto;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AHASS Katalog',
      debugShowCheckedModeBanner: false,
      theme: temaHonda,
      builder: (context, child) =>
          RepaintBoundary(key: kunciLayar, child: child),
      home: HomeShell(db: db, foto: foto),
    );
  }
}

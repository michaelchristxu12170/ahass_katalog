import 'package:material_ui/material_ui.dart';

import 'app/home_shell.dart';
import 'app/theme.dart';
import 'core/database/app_database.dart';

void main() {
  runApp(AhassApp(db: AppDatabase()));
}

class AhassApp extends StatelessWidget {
  const AhassApp({super.key, required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AHASS Katalog',
      debugShowCheckedModeBanner: false,
      theme: temaHonda,
      home: HomeShell(db: db),
    );
  }
}

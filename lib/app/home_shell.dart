import 'package:material_ui/material_ui.dart';

import '../core/database/app_database.dart';
import '../core/services/foto_service.dart';
import '../features/motor/motor_page.dart';
import '../features/setelan/setelan_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.db, required this.foto});

  final AppDatabase db;
  final FotoService foto;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          const _Placeholder('Katalog'),
          MotorPage(dao: widget.db.motorDao, foto: widget.foto),
          const _Placeholder('Belajar'),
          SetelanPage(dao: widget.db.motorDao),
        ],
      ),
      // NavigationBar sudah menangani safe area bawah.
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.inventory_2),
            label: 'Katalog',
          ),
          NavigationDestination(icon: Icon(Icons.two_wheeler), label: 'Motor'),
          NavigationDestination(icon: Icon(Icons.school), label: 'Belajar'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Setelan'),
        ],
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder(this.judul);

  final String judul;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: const Center(child: Text('Segera hadir')),
    );
  }
}

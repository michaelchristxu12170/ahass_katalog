import 'package:material_ui/material_ui.dart';

const merahHonda = Color(0xFFCC0000);
const merahTerang = Color(0xFFE60012);
const arang = Color(0xFF222222);

final temaHonda = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: merahHonda).copyWith(
    primary: merahHonda,
    onPrimary: Colors.white,
    secondary: merahTerang,
    surface: Colors.white,
    onSurface: arang,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: merahHonda,
    foregroundColor: Colors.white,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: merahHonda,
    foregroundColor: Colors.white,
  ),
  navigationBarTheme: const NavigationBarThemeData(
    indicatorColor: Color(0x33E60012),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(),
  ),
);

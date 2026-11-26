import 'package:flutter/material.dart';
import 'screens/lista_personagens_screen.dart';

void main() {
  runApp(const ApiCatalogoApp());
}

class ApiCatalogoApp extends StatelessWidget {
  const ApiCatalogoApp({super.key});

  static const Color primaryTeal = Color(0xFF005F60);
  static const Color backgroundGelo = Color(0xFFF4F8F8);
  static const Color textDarkNavy = Color(0xFF102A43);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ApiCatalogo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundGelo,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryTeal,
          primary: primaryTeal,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryTeal,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryTeal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const ListaPersonagensScreen(),
    );
  }
}

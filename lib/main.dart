import 'package:flutter/material.dart';
import 'package:nusa_kuis/ui/kategori/kategori_screen.dart';

void main() {
  runApp(const NusaKuisApp());
}

class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF6C0029);
    return MaterialApp(
      title: 'NusaKuis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          surface: const Color(0xFFFFF8F7),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF8F7),
          foregroundColor: Color(0xFF24191A),
          centerTitle: false,
        ),
        fontFamily: 'Roboto',
      ),
      home: const KategoriScreen(),
    );
  }
}

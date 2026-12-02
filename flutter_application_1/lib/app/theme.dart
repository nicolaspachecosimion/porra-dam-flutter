import 'package:flutter/material.dart';

class AppColores {
  static const Color verde = Color(0xFF0B7A44);
  static const Color verdeClaro = Color(0xFFE8F5E9);
  static const Color papel = Color(0xFFF3F3F0);
  static const Color tinta = Color(0xFF1D1F1B);
}

ThemeData construirTemaApp() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColores.verde,
      surface: AppColores.papel,
    ),
    scaffoldBackgroundColor: AppColores.papel,
  );
}
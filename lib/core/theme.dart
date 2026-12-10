import 'package:flutter/material.dart';

/// Configuración de temas Material 3 para **Easy Recipe**.
class AppTheme {
  static const Color _seedColor = Color(0xFFD95D39);

  /// Tema claro de alto contraste.
  static ThemeData lightHighContrast() => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
      contrastLevel: 1.0,
    ),
  );

  /// Tema oscuro de alto contraste.
  static ThemeData darkHighContrast() => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
      contrastLevel: 1.0,
    ),
  );
}

import 'package:flutter/material.dart';

/// Contiene la configuración del tema principal de la aplicación.
class AppTheme {
  AppTheme._();

  // Color primario definido desde el valor hexadecimal.
  static const Color _primaryColor = Color(0xFF340A6B);

  /// Tema claro para la aplicación.
  static final ThemeData lightTheme = ThemeData(
    // Habilita Material Design 3.
    useMaterial3: true,

    // Define el esquema de colores basado en un color semilla.
    // Material 3 generará una paleta de colores armoniosa a partir de este.
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryColor,
    ),

    // Puedes añadir más personalizaciones aquí.
    // Por ejemplo, para el AppBar:
    appBarTheme: const AppBarTheme(
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white, // Color del texto y los iconos del AppBar
      elevation: 2.0,
      centerTitle: true,
    ),
  );
}
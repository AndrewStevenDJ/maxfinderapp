
import 'package:flutter/material.dart';

/// Contiene los estilos de texto personalizados de la aplicación.
class AppTextStyles {
  // Constructor privado para evitar que la clase sea instanciada.
  AppTextStyles._();

  /// Estilo para las etiquetas de los campos de entrada (Número A, B, C).
  static const TextStyle inputLabel = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
  );

  /// Estilo para el número resultante (el más grande).
  /// Es grande y llamativo para destacar el resultado.
  static const TextStyle resultNumber = TextStyle(
    fontSize: 48.0,
    fontWeight: FontWeight.bold,
    color: Color(0xFF340A6B), // Usa el color primario para consistencia.
  );
}

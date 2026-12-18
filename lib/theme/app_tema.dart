import 'package:flutter/material.dart';

/// Paleta de la app: si quieres cambiar un color, solo se cambia aquí.
class Colores {
  Colores._();

  static const texto = Color(0xFF1B1B1F);
  static const textoSuave = Color(0xFF5F5A63);
  static const rosa = Color(0xFFFF5E9C);
  static const naranja = Color(0xFFFF9A6B);
  static const durazno = Color(0xFFFFD9A8);
  static const crema = Color(0xFFFFF4E6);
  static const peligro = Color(0xFFE5484D);
}

/// Estilo de los títulos grandes (letra serif).
const estiloTitulo = TextStyle(
  fontFamily: 'serif',
  fontSize: 36,
  fontWeight: FontWeight.w700,
  height: 1.15,
  color: Colores.texto,
);

/// Tema global de la aplicación.
ThemeData crearTema() {
  final esquema = ColorScheme.fromSeed(
    seedColor: Colores.rosa,
    brightness: Brightness.light,
  ).copyWith(onSurface: Colores.texto);

  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colores.texto,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colores.texto,
        side: const BorderSide(color: Colores.texto, width: 1.5),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Colores.texto),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (estados) => estados.contains(WidgetState.selected)
            ? Colores.texto
            : Colors.transparent,
      ),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      side: const BorderSide(color: Colores.texto, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colores.texto,
      contentTextStyle: const TextStyle(color: Colors.white),
      actionTextColor: Colores.durazno,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
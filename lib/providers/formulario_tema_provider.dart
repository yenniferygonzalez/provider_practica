import 'package:flutter/foundation.dart';
import '../models/tema.dart';

/// Guarda lo que la persona escribe en el formulario de "Nuevo tema".
/// Lo comparten las dos pantallas del flujo (formulario y resumen).
class FormularioTemaProvider extends ChangeNotifier {
  String _titulo = '';
  String _detalle = '';

  String get titulo => _titulo;
  String get detalle => _detalle;

  void actualizarTitulo(String valor) {
    _titulo = valor;
    notifyListeners();
  }

  void actualizarDetalle(String valor) {
    _detalle = valor;
    notifyListeners();
  }

  void limpiar() {
    _titulo = '';
    _detalle = '';
    notifyListeners();
  }

  /// Devuelve el mensaje de error, o null si el valor es válido.
  String? validarTitulo(String? valor, Iterable<Tema> existentes) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return 'Escribe el nombre del tema';
    if (texto.length < 3) return 'Usa al menos 3 caracteres';
    final repetido = existentes.any(
      (tema) => tema.titulo.toLowerCase() == texto.toLowerCase(),
    );
    if (repetido) return 'Ese tema ya existe';
    return null;
  }

  String? validarDetalle(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isNotEmpty && texto.length < 5) {
      return 'Escribe al menos 5 caracteres o déjalo vacío';
    }
    return null;
  }
}
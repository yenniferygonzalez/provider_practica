import 'package:flutter/foundation.dart';
import '../models/tema.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Guarda la lista de temas y avisa a la interfaz cuando cambia.
class TemasProvider extends ChangeNotifier {
  final List<Tema> _temas = [
    Tema('Widgets', 'Piezas de la interfaz'),
    Tema('Layouts', 'Row, Column y Stack'),
    Tema('setState', 'Estado local'),
    Tema('Provider', 'Estado compartido'),
  ];

  bool _recargando = false;
  bool _cargado = false;

  TemasProvider() {
    _cargar();
  }

  Future<void> _cargar() async {
    final prefs = await SharedPreferences.getInstance();
    final guardados = prefs.getStringList('temas');
    if (guardados != null) {
      _temas.clear();
      for (final texto in guardados) {
        final m = jsonDecode(texto);
        _temas.add(Tema(m['titulo'], m['detalle'],
            completado: m['completado'], repasos: m['repasos']));
      }
    }
    _cargado = true;
    notifyListeners();
  }

  Future<void> _guardar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('temas', [
      for (final t in _temas)
        jsonEncode({
          'titulo': t.titulo,
          'detalle': t.detalle,
          'completado': t.completado,
          'repasos': t.repasos,
        }),
    ]);
  }

  // Cada cambio que se avisa, también se guarda.
  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_cargado) _guardar();
  }

  /// Lista de solo lectura: solo se modifica con los métodos de esta clase.
  List<Tema> get temas => List.unmodifiable(_temas);

  bool get recargando => _recargando;

  int get total => _temas.length;

  int get completados => _temas.where((t) => t.completado).length;

  int get repasosTotales => _temas.fold(0, (suma, t) => suma + t.repasos);

  double get progreso => _temas.isEmpty ? 0 : completados / _temas.length;

  bool existeTitulo(String titulo) => _temas.any(
        (t) => t.titulo.toLowerCase() == titulo.toLowerCase(),
      );

  /// Recarga simulada: por ahora los temas viven en memoria, así que solo
  /// se espera un momento para mostrar el esqueleto.
  /// En el Día 8, aquí se leerán los datos del almacenamiento local.
  Future<void> recargar() async {
    if (_recargando) return;
    _recargando = true;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 900));
    _recargando = false;
    notifyListeners();
  }

  void agregar(String titulo, String detalle) {
    _temas.add(Tema(titulo, detalle));
    notifyListeners();
  }

  /// Elimina el tema y devuelve su posición (sirve para deshacer).
  int eliminar(Tema tema) {
    final indice = _temas.indexOf(tema);
    if (indice == -1) return -1;
    _temas.removeAt(indice);
    notifyListeners();
    return indice;
  }

  void restaurar(int indice, Tema tema) {
    _temas.insert(indice.clamp(0, _temas.length), tema);
    notifyListeners();
  }

  void cambiarCompletado(Tema tema, bool valor) {
    tema.completado = valor;
    notifyListeners();
  }

  void sumarRepaso(Tema tema) {
    tema.repasos++;
    notifyListeners();
  }

  void restarRepaso(Tema tema) {
    if (tema.repasos == 0) return;
    tema.repasos--;
    notifyListeners();
  }
}
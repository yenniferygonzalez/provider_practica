import 'package:flutter/foundation.dart';
import '../models/tema.dart';

/// Guarda la lista de temas y avisa a la interfaz cuando cambia.
class TemasProvider extends ChangeNotifier {
  final List<Tema> _temas = [
    Tema('Widgets', 'Piezas de la interfaz'),
    Tema('Layouts', 'Row, Column y Stack'),
    Tema('setState', 'Estado local'),
    Tema('Provider', 'Estado compartido'),
  ];

  /// Lista de solo lectura: solo se modifica con los métodos de esta clase.
  List<Tema> get temas => List.unmodifiable(_temas);

  int get total => _temas.length;

  int get completados => _temas.where((t) => t.completado).length;
  int get repasosTotales => _temas.fold(0, (suma, t) => suma + t.repasos);

  double get progreso => _temas.isEmpty ? 0 : completados / _temas.length;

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
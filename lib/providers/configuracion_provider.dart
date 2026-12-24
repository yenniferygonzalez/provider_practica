import 'package:flutter/foundation.dart';

class ConfiguracionProvider extends ChangeNotifier {
  bool _temaAzul = false;          // el dato (privado)
  bool get temaAzul => _temaAzul;  // para leerlo desde fuera

  void cambiarTema() {             // para modificarlo
    _temaAzul = !_temaAzul;
    notifyListeners();             // avisa que hubo un cambio
  }
  
  String _idioma = 'es';
  String get idioma => _idioma;

  String texto(String es, String en) => _idioma == 'es' ? es : en;

  void cambiarIdioma() {
    _idioma = _idioma == 'es' ? 'en' : 'es';
    notifyListeners();
  }
}
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfiguracionProvider extends ChangeNotifier {
  ConfiguracionProvider() {
    _cargar();
  }

  Future<void> _cargar() async {
    final prefs = await SharedPreferences.getInstance();
    _temaAzul = prefs.getBool('temaAzul') ?? false;
    notifyListeners();
  }

  bool _temaAzul = false;          // el dato (privado)
  bool get temaAzul => _temaAzul;  // para leerlo desde fuera

  Future<void> cambiarTema() async {
    _temaAzul = !_temaAzul;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('temaAzul', _temaAzul);
  }
  
  String _idioma = 'es';
  String get idioma => _idioma;

  String texto(String es, String en) => _idioma == 'es' ? es : en;

  void cambiarIdioma() {
    _idioma = _idioma == 'es' ? 'en' : 'es';
    notifyListeners();
  }
}
import 'package:flutter/foundation.dart';

/// Imprime en la consola cuando un widget se reconstruye.
/// Solo funciona en modo debug, así que no afecta a la app final.
void registrarReconstruccion(String widget) {
  if (kDebugMode) debugPrint('Reconstruye: $widget');
}
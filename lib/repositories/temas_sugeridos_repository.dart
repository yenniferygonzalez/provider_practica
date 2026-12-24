import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/tema_sugerido.dart';
import '../services/trivia_service.dart';

/// Error con un mensaje listo para mostrarse a la persona.
class ErrorDeApi implements Exception {
  ErrorDeApi(this.mensaje);

  final String mensaje;
}

/// Capa de repositorio: usa el servicio y traduce los errores técnicos
/// a mensajes claros. También ordena los datos antes de entregarlos.
class TemasSugeridosRepository {

  void cerrar() => _servicio.cerrar();
  TemasSugeridosRepository(this._servicio);

  final TriviaService _servicio;

  Future<List<TemaSugerido>> obtener() async {
    try {
      final temas = await _servicio.obtenerCategorias();
      temas.sort((a, b) => a.nombre.compareTo(b.nombre));
      return temas;
    } on TimeoutException {
      throw ErrorDeApi('La conexión tardó demasiado. Intenta de nuevo.');
    } on http.ClientException {
      throw ErrorDeApi('No se pudo conectar. Revisa tu internet.');
    } on ErrorHttp catch (e) {
      if (e.codigo == 429) {
        throw ErrorDeApi('Hiciste muchas solicitudes. Espera unos segundos.');
      }
      throw ErrorDeApi('El servidor respondió con un error (${e.codigo}).');
    } on FormatException {
      throw ErrorDeApi('La respuesta del servidor no se pudo leer.');
    } on TypeError {
      throw ErrorDeApi('La respuesta del servidor tiene un formato inesperado.');
    }
  }
}
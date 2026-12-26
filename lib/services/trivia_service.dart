import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/tema_sugerido.dart';

/// Se lanza cuando la API responde con un código distinto de 200.
class ErrorHttp implements Exception {
  ErrorHttp(this.codigo);

  final int codigo;
}

/// Capa de servicio: solo sabe hablar con la API (red y JSON).
/// No decide qué mensaje ve la persona ni guarda estado.
class TriviaService {
  void cerrar() => _cliente.close();
  TriviaService({http.Client? cliente}) : _cliente = cliente ?? http.Client();

  final http.Client _cliente;
  static final _url = Uri.parse('https://opentdb.com/api_category.php');

  Future<List<TemaSugerido>> obtenerCategorias() async {
    final respuesta =
        await _cliente.get(_url).timeout(const Duration(seconds: 10));

    if (respuesta.statusCode != 200) {
      throw ErrorHttp(respuesta.statusCode);
    }

    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final categorias = datos['trivia_categories'] as List<dynamic>;
    return categorias
        .map((c) => TemaSugerido.fromJson(c as Map<String, dynamic>))
        .toList();
  }
}
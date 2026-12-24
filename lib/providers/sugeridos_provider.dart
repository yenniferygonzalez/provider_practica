import 'package:flutter/foundation.dart';
import '../models/tema_sugerido.dart';
import '../repositories/temas_sugeridos_repository.dart';
import 'temas_provider.dart';

/// Los cuatro estados posibles de la carga.
enum EstadoCarga { inicial, cargando, exito, error }

/// Guarda el estado de la carga de temas sugeridos y avisa a la pantalla.
class SugeridosProvider extends ChangeNotifier {
  SugeridosProvider(this._repositorio);

  @override
  void dispose() {
    _repositorio.cerrar();
    super.dispose();
  }

  final TemasSugeridosRepository _repositorio;

  /// Tiempo mínimo que se muestra el esqueleto, para que no parpadee
  /// cuando la red es muy rápida.
  static const _duracionMinima = Duration(milliseconds: 700);

  EstadoCarga _estado = EstadoCarga.inicial;
  List<TemaSugerido> _temas = [];
  String _mensajeError = '';

  EstadoCarga get estado => _estado;
  List<TemaSugerido> get temas => List.unmodifiable(_temas);
  String get mensajeError => _mensajeError;
  TemasProvider? _temasProvider;

  /// Recibe el provider del que depende.
  void conectar(TemasProvider temas) => _temasProvider = temas;

  void agregarATemas(TemaSugerido tema) {
    final destino = _temasProvider;
    if (destino == null || destino.existeTitulo(tema.nombre)) return;
    destino.agregar(tema.nombre, 'Sugerido desde Open Trivia DB');
  }

  /// Carga los temas solo la primera vez que se necesitan.
  Future<void> cargarSiHaceFalta() async {
    if (_estado == EstadoCarga.inicial) await cargar();
  }

  /// Pide los datos de nuevo. Se usa al deslizar para recargar y al reintentar.
  Future<void> cargar() async {
    if (_estado == EstadoCarga.cargando) return; // evita cargas duplicadas

    _estado = EstadoCarga.cargando;
    notifyListeners();

    try {
      final resultado = await Future.wait<Object?>(<Future<Object?>>[
        _repositorio.obtener(),
        Future<void>.delayed(_duracionMinima),
      ]);
      _temas = resultado[0] as List<TemaSugerido>;
      _estado = EstadoCarga.exito;
    } on ErrorDeApi catch (e) {
      _mensajeError = e.mensaje;
      _estado = EstadoCarga.error;
    }
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tema_sugerido.dart';
import '../providers/sugeridos_provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../widgets/efectos.dart';
import '../widgets/encabezado_pantalla.dart';
import '../widgets/esqueleto.dart';

class SugeridosScreen extends StatefulWidget {
  const SugeridosScreen({super.key});

  @override
  State<SugeridosScreen> createState() => _SugeridosScreenState();
}

class _SugeridosScreenState extends State<SugeridosScreen> {
  @override
  void initState() {
    super.initState();
    // Se espera al primer frame: llamar notifyListeners() durante el build
    // provoca un error.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<SugeridosProvider>().cargarSiHaceFalta();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            const EncabezadoPantalla(titulo: 'Temas sugeridos'),
            Expanded(
              child: Consumer<SugeridosProvider>(
                builder: (context, provider, _) {
                  return RefreshIndicator(
                    color: Colores.texto,
                    // Al deslizar hacia abajo se vuelve a pedir la lista.
                    onRefresh: provider.cargar,
                    child: ListView(
                      // Permite deslizar aunque el contenido sea corto.
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                      // Un caso por cada estado de la carga.
                      children: switch (provider.estado) {
                        EstadoCarga.inicial ||
                        EstadoCarga.cargando =>
                          const [EsqueletoListaSugeridos()],
                        EstadoCarga.error => [
                            _ConError(
                              mensaje: provider.mensajeError,
                              onReintentar: provider.cargar,
                            ),
                          ],
                        EstadoCarga.exito => [
                            for (final tema in provider.temas)
                              _TarjetaSugerido(tema: tema),
                          ],
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Estado error.
class _ConError extends StatelessWidget {
  const _ConError({required this.mensaje, required this.onReintentar});

  final String mensaje;
  final VoidCallback onReintentar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: TarjetaVidrio(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 40),
            const SizedBox(height: 12),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
              onPressed: onReintentar,
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaSugerido extends StatelessWidget {
  const _TarjetaSugerido({required this.tema});

  final TemaSugerido tema;

  @override
  Widget build(BuildContext context) {
    // select: solo se reconstruye si cambia si este tema ya está agregado.
    final agregado = context
        .select<TemasProvider, bool>((p) => p.existeTitulo(tema.nombre));

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TarjetaVidrio(
        padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                tema.nombre,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            agregado
                ? const Etiqueta(
                    texto: 'Agregado',
                    fondo: Color(0xFFDDF3E4),
                    color: Color(0xFF1F7A3E),
                  )
                : IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colores.texto,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add),
                    onPressed: () => context
                        .read<TemasProvider>()
                        .agregar(tema.nombre, 'Sugerido desde Open Trivia DB'),
                  ),
          ],
        ),
      ),
    );
  }
}
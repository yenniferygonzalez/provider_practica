import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tema.dart';
import '../providers/formulario_tema_provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../utils/registro_rebuilds.dart';
import '../widgets/efectos.dart';
import '../widgets/encabezado_pantalla.dart';
import '../widgets/esqueleto.dart';
import '../widgets/tema_card.dart';
import 'formulario_tema_screen.dart';
import 'sugeridos_screen.dart';

class ListaScreen extends StatelessWidget {
  const ListaScreen({super.key});

  void _abrirFormulario(BuildContext context) {
    // Empieza con el formulario vacío cada vez que se abre.
    context.read<FormularioTemaProvider>().limpiar();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FormularioTemaScreen()),
    );
  }

  void _abrirSugeridos(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SugeridosScreen()),
    );
  }

  void _eliminarTema(BuildContext context, Tema tema) {
    final provider = context.read<TemasProvider>();
    final indice = provider.eliminar(tema);
    if (indice == -1) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          duration: const Duration(seconds: 4),
          content: Text('"${tema.titulo}" eliminado'),
          action: SnackBarAction(
            label: 'Deshacer',
            onPressed: () => provider.restaurar(indice, tema),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            const EncabezadoPantalla(titulo: 'Temas a estudiar'),
            Expanded(
              // Consumer: solo esta lista se reconstruye cuando cambia el estado.
              child: Consumer<TemasProvider>(
                builder: (context, estado, _) {
                  registrarReconstruccion('lista de temas (Consumer)');
                  final temas = estado.temas;
                  return RefreshIndicator(
                    color: Colores.texto,
                    // Al deslizar hacia abajo se recarga la lista.
                    onRefresh: estado.recargar,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                      children: [
                        const _ProgresoCompacto(),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Agregar tema'),
                          onPressed: () => _abrirFormulario(context),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.lightbulb_outline),
                          label: const Text('Temas sugeridos'),
                          onPressed: () => _abrirSugeridos(context),
                        ),
                        const SizedBox(height: 20),
                        if (estado.recargando)
                          EsqueletoListaTemas(
                            cantidad: temas.length.clamp(2, 6),
                          )
                        else ...[
                          if (temas.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(24),
                              child: Center(
                                child: Text('No hay temas. Agrega uno.'),
                              ),
                            ),
                          for (final tema in temas)
                            TemaCard(
                              tema: tema,
                              onCambiarCompletado: (valor) => context
                                  .read<TemasProvider>()
                                  .cambiarCompletado(tema, valor),
                              onSumarRepaso: () => context
                                  .read<TemasProvider>()
                                  .sumarRepaso(tema),
                              onRestarRepaso: () => context
                                  .read<TemasProvider>()
                                  .restarRepaso(tema),
                              onEliminar: () => _eliminarTema(context, tema),
                            ),
                        ],
                      ],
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

/// Progreso en una sola línea, sin tarjeta, para distinguirlo de los temas.
/// Usa select: solo se reconstruye si cambian los completados o el total.
class _ProgresoCompacto extends StatelessWidget {
  const _ProgresoCompacto();

  @override
  Widget build(BuildContext context) {
    registrarReconstruccion('progreso de la lista (select)');
    final completados =
        context.select<TemasProvider, int>((p) => p.completados);
    final total = context.select<TemasProvider, int>((p) => p.total);
    final progreso = total == 0 ? 0.0 : completados / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Progreso',
              style: TextStyle(fontSize: 13, color: Colores.texto),
            ),
            Text(
              '$completados de $total',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(end: progreso),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          builder: (context, valor, _) => LinearProgressIndicator(
            value: valor,
            minHeight: 4,
            color: Colores.texto,
            backgroundColor: Colors.white.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}
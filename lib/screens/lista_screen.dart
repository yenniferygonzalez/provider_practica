import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tema.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../widgets/efectos.dart';
import '../widgets/tema_card.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final controladorTitulo = TextEditingController();
  final controladorDetalle = TextEditingController();

  Future<void> agregarTema() async {
    controladorTitulo.clear();
    controladorDetalle.clear();
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nuevo tema'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controladorTitulo,
              autofocus: true,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Nombre del tema'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controladorDetalle,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(labelText: 'Detalle'),
              onSubmitted: (_) => Navigator.pop(dialogContext, true),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Agregar'),
          ),
        ],
      ),
    );
    final titulo = controladorTitulo.text.trim();
    final detalle = controladorDetalle.text.trim();
    if (confirmado != true || titulo.isEmpty || !mounted) return;
    // read: solo ejecuta una acción, no necesita reconstruir este widget.
    context.read<TemasProvider>().agregar(titulo, detalle);
  }

  void eliminarTema(Tema tema) {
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
  void dispose() {
    controladorTitulo.dispose(); // libera los controladores
    controladorDetalle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // watch: esta pantalla se reconstruye cuando el Provider avisa un cambio.
    final temas = context.watch<TemasProvider>().temas;

    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            // Fuera del ListView: se queda fijo mientras la lista se desplaza.
            const _Encabezado(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  const _ProgresoCompacto(),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar tema'),
                    onPressed: agregarTema,
                  ),
                  const SizedBox(height: 20),
                  if (temas.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: Text('No hay temas. Agrega uno.')),
                    ),
                  for (final tema in temas)
                    TemaCard(
                      tema: tema,
                      onCambiarCompletado: (valor) => context
                          .read<TemasProvider>()
                          .cambiarCompletado(tema, valor),
                      onSumarRepaso: () =>
                          context.read<TemasProvider>().sumarRepaso(tema),
                      onRestarRepaso: () =>
                          context.read<TemasProvider>().restarRepaso(tema),
                      onEliminar: () => eliminarTema(tema),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barra superior fija: botón de regresar y título.
class _Encabezado extends StatelessWidget {
  const _Encabezado();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.5),
              foregroundColor: Colores.texto,
            ),
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Temas a estudiar',
              style: estiloTitulo.copyWith(fontSize: 28),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Progreso en una sola línea, sin tarjeta, para distinguirlo de los temas.
/// Lee el Provider por su cuenta: al marcar un tema solo se reconstruye esto.
class _ProgresoCompacto extends StatelessWidget {
  const _ProgresoCompacto();

  @override
  Widget build(BuildContext context) {
    final estado = context.watch<TemasProvider>();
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
              '${estado.completados} de ${estado.total}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(end: estado.progreso),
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
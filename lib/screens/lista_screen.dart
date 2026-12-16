import 'package:flutter/material.dart';
import '../models/tema.dart';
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
  final List<Tema> temas = [
    Tema('Widgets', 'Piezas de la interfaz'),
    Tema('Layouts', 'Row, Column y Stack'),
    Tema('setState', 'Estado local'),
    Tema('Provider', 'Estado compartido'),
  ];

  int get completados => temas.where((t) => t.completado).length;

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
    setState(() => temas.add(Tema(titulo, detalle)));
  }

  void eliminarTema(Tema tema) {
    final indice = temas.indexOf(tema);
    if (indice == -1) return;
    setState(() => temas.removeAt(indice));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          duration: const Duration(seconds: 4),
          content: Text('"${tema.titulo}" eliminado'),
          action: SnackBarAction(
            label: 'Deshacer',
            onPressed: () => setState(
              () => temas.insert(indice.clamp(0, temas.length), tema),
            ),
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
    return Scaffold(
      body: Fondo(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.5),
                  foregroundColor: Colores.texto,
                ),
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Temas a estudiar', style: estiloTitulo),
            const SizedBox(height: 4),
            const Text(
              'Marca lo que ya estudiaste',
              style: TextStyle(color: Colores.textoSuave),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Agregar tema'),
              onPressed: agregarTema,
            ),
            const SizedBox(height: 20),
            TarjetaVidrio(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Progreso',
                      style: TextStyle(color: Colores.textoSuave)),
                  const SizedBox(height: 8),
                  Text(
                    '$completados / ${temas.length}',
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 44,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: temas.isEmpty ? 0 : completados / temas.length,
                    color: Colores.texto,
                    backgroundColor: Colors.white.withValues(alpha: 0.6),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (temas.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No hay temas. Agrega uno.')),
              ),
            for (final tema in temas)
              TemaCard(
                tema: tema,
                onCambiarCompletado: (valor) =>
                    setState(() => tema.completado = valor),
                onRepasar: () => setState(() => tema.repasos++),
                onEliminar: () => eliminarTema(tema),
              ),
          ],
        ),
      ),
    );
  }
}
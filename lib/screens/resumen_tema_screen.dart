  import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/formulario_tema_provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../widgets/efectos.dart';
import '../widgets/encabezado_pantalla.dart';

class ResumenTemaScreen extends StatelessWidget {
  const ResumenTemaScreen({super.key});

  void _guardar(BuildContext context) {
    final formulario = context.read<FormularioTemaProvider>();
    context
        .read<TemasProvider>()
        .agregar(formulario.titulo.trim(), formulario.detalle.trim());

    // Se guardan antes de cerrar las pantallas, porque después el context
    // de esta pantalla ya no es seguro de usar.
    final navegador = Navigator.of(context);
    final mensajes = ScaffoldMessenger.of(context);

    // Cierra el resumen y el formulario para volver a la lista.
    navegador.pop();
    navegador.pop();
    mensajes
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          persist: false,
          duration: Duration(seconds: 3),
          content: Text('Tema agregado'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    // watch: esta pantalla muestra lo que guardó el formulario en el Provider.
    final formulario = context.watch<FormularioTemaProvider>();
    final detalle = formulario.detalle.trim();

    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            const EncabezadoPantalla(titulo: 'Confirmar tema'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Paso 2 de 2 · Revisa antes de guardar',
                      style: TextStyle(color: Colores.texto),
                    ),
                    const SizedBox(height: 16),
                    TarjetaVidrio(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Etiqueta(
                            texto: 'Nuevo tema',
                            fondo: Color(0xFFFFE3D6),
                            color: Color(0xFFD9480F),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            formulario.titulo.trim(),
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            detalle.isEmpty ? 'Sin detalle' : detalle,
                            style: const TextStyle(color: Colores.textoSuave),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      icon: const Icon(Icons.check),
                      label: const Text('Guardar tema'),
                      onPressed: () => _guardar(context),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Editar'),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
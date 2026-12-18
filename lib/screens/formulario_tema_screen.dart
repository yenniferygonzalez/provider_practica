import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/formulario_tema_provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../widgets/efectos.dart';
import '../widgets/encabezado_pantalla.dart';
import 'resumen_tema_screen.dart';

class FormularioTemaScreen extends StatefulWidget {
  const FormularioTemaScreen({super.key});

  @override
  State<FormularioTemaScreen> createState() => _FormularioTemaScreenState();
}

class _FormularioTemaScreenState extends State<FormularioTemaScreen> {
  // La llave identifica al formulario y permite validarlo desde el botón.
  final _formKey = GlobalKey<FormState>();

  void _continuar() {
    // validate() ejecuta el validator de todos los campos.
    if (!_formKey.currentState!.validate()) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResumenTemaScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // read: aquí solo se guarda lo escrito y se valida; no hace falta redibujar.
    final formulario = context.read<FormularioTemaProvider>();
    final temas = context.read<TemasProvider>();

    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            const EncabezadoPantalla(titulo: 'Nuevo tema'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Paso 1 de 2 · Escribe los datos del tema',
                        style: TextStyle(color: Colores.texto),
                      ),
                      const SizedBox(height: 16),
                      TarjetaVidrio(
                        child: Column(
                          children: [
                            TextFormField(
                              initialValue: formulario.titulo,
                              maxLength: 40,
                              textInputAction: TextInputAction.next,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              decoration: const InputDecoration(
                                labelText: 'Nombre del tema',
                              ),
                              onChanged: formulario.actualizarTitulo,
                              validator: (valor) => formulario
                                  .validarTitulo(valor, temas.temas),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              initialValue: formulario.detalle,
                              maxLength: 80,
                              textInputAction: TextInputAction.done,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              decoration: const InputDecoration(
                                labelText: 'Detalle (opcional)',
                              ),
                              onChanged: formulario.actualizarDetalle,
                              validator: formulario.validarDetalle,
                              onFieldSubmitted: (_) => _continuar(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Continuar'),
                        onPressed: _continuar,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
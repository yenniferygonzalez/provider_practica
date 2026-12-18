import 'package:flutter/material.dart';
import '../theme/app_tema.dart';

/// Barra superior fija: botón de regresar y título de la pantalla.
class EncabezadoPantalla extends StatelessWidget {
  const EncabezadoPantalla({super.key, required this.titulo});

  final String titulo;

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
              titulo,
              style: estiloTitulo.copyWith(fontSize: 28),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/tema.dart';
import '../theme/app_tema.dart';
import 'efectos.dart';

/// Tarjeta de un tema. No guarda estado: recibe los datos y avisa con funciones.
class TemaCard extends StatelessWidget {
  const TemaCard({
    super.key,
    required this.tema,
    required this.onCambiarCompletado,
    required this.onSumarRepaso,
    required this.onRestarRepaso,
    required this.onEliminar,
  });

  final Tema tema;
  final ValueChanged<bool> onCambiarCompletado;
  final VoidCallback onSumarRepaso;
  final VoidCallback onRestarRepaso;
  final VoidCallback onEliminar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Dismissible(
          key: ObjectKey(tema),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            color: Colores.peligro,
            child: const Icon(Icons.delete_outline, color: Colors.white),
          ),
          onDismissed: (_) => onEliminar(),
          child: Aparecer(
            child: TarjetaVidrio(
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: tema.completado,
                    onChanged: (valor) => onCambiarCompletado(valor ?? false),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        _etiquetaEstado(),
                        const SizedBox(height: 6),
                        Text(
                          tema.titulo,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            decoration: tema.completado
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        if (tema.detalle.isNotEmpty)
                          Text(
                            tema.detalle,
                            style: const TextStyle(color: Colores.textoSuave),
                          ),
                        Row(
                          children: [
                            const Text('Repasos:'),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed:
                                  tema.repasos > 0 ? onRestarRepaso : null,
                            ),
                            Text(
                              '${tema.repasos}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: onSumarRepaso,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: onEliminar,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _etiquetaEstado() {
    return tema.completado
        ? const Etiqueta(
            texto: 'Completado',
            fondo: Color(0xFFDDF3E4),
            color: Color(0xFF1F7A3E),
          )
        : const Etiqueta(
            texto: 'Pendiente',
            fondo: Color(0xFFFFE3D6),
            color: Color(0xFFD9480F),
          );
  }
}
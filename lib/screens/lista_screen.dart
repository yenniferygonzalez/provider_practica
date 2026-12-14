import 'package:flutter/material.dart';
import '../widgets/efectos.dart';

class ListaScreen extends StatelessWidget {
  const ListaScreen({super.key});

  static const temas = [
    (Icons.widgets, 'Widgets', 'Piezas de la interfaz'),
    (Icons.dashboard, 'Layouts', 'Row, Column y Stack'),
    (Icons.refresh, 'setState', 'Estado local'),
    (Icons.share, 'Provider', 'Estado compartido'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Fondo(
        child: Column(
          children: [
            const Row(
              children: [
                BackButton(),
                Text('Temas a estudiar', style: TextStyle(fontSize: 22)),
              ],
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: temas.length,
                itemBuilder: (context, i) {
                  final (icono, titulo, detalle) = temas[i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Aparecer(
                      orden: i,
                      child: TarjetaVidrio(
                        child: Row(
                          children: [
                            Icon(icono, color: const Color(0xFF2DD4BF)),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(titulo, style: const TextStyle(fontSize: 18)),
                                Text(detalle),
                              ],
                            ),
                          ],
                        ),
                      ),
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
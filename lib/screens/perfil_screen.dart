import 'package:flutter/material.dart';
import '../widgets/efectos.dart';
import 'lista_screen.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Fondo(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Aparecer(
                  child: CircleAvatar(
                    radius: 58,
                    backgroundColor: Color(0xFF2DD4BF),
                    child: CircleAvatar(
                      radius: 54,
                      backgroundColor: Color(0xFF0B1F3A),
                      child: Text('YG', style: TextStyle(fontSize: 44)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Aparecer(
                  orden: 1,
                  child: TarjetaVidrio(
                    child: Column(
                      children: [
                        Text('Yennifer Garcia',
                            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                        Text('Practicante de desarrollo móvil'),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.location_on, size: 18),
                            SizedBox(width: 6),
                            Text('Ciudad de México'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Aparecer(
                  orden: 2,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.menu_book),
                    label: const Text('Ver temas'),
                    onPressed: () => Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, _, _) => const ListaScreen(),
                        transitionsBuilder: (_, animacion, _, child) =>
                            FadeTransition(opacity: animacion, child: child),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
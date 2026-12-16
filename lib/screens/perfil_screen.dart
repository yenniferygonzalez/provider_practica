import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../widgets/efectos.dart';
import 'lista_screen.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  void _abrirTemas(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const ListaScreen(),
        transitionsBuilder: (_, animacion, _, child) =>
            FadeTransition(opacity: animacion, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Fondo(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
          children: [
            const Aparecer(child: _Avatar()),
            const SizedBox(height: 32),
            const Aparecer(
              orden: 1,
              child: Text(
                'Hola, Yennifer',
                textAlign: TextAlign.center,
                style: estiloTitulo,
              ),
            ),
            const SizedBox(height: 8),
            const Aparecer(
              orden: 1,
              child: Text(
                'Servicio social · Flutter con Provider',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colores.textoSuave),
              ),
            ),
            const SizedBox(height: 32),
            const Aparecer(
              orden: 2,
              child: TarjetaVidrio(
                child: Column(
                  children: [
                    Text(
                      'Yennifer García',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text('Practicante de desarrollo móvil'),
                    SizedBox(height: 12),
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
            const SizedBox(height: 16),
            const Aparecer(orden: 3, child: _ResumenProgreso()),
            const SizedBox(height: 24),
            Aparecer(
              orden: 4,
              child: FilledButton.icon(
                icon: const Icon(Icons.menu_book),
                label: const Text('Ver temas'),
                onPressed: () => _abrirTemas(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Muestra el progreso leído del Provider. Es un widget aparte para que,
/// al cambiar el estado, solo se reconstruya esta tarjeta y no todo el perfil.
class _ResumenProgreso extends StatelessWidget {
  const _ResumenProgreso();

  @override
  Widget build(BuildContext context) {
    final estado = context.watch<TemasProvider>();
    return TarjetaVidrio(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Mi progreso',
              style: TextStyle(color: Colores.textoSuave)),
          const SizedBox(height: 8),
          Text(
            '${estado.completados} de ${estado.total} temas completados',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: estado.progreso,
            color: Colores.texto,
            backgroundColor: Colors.white.withValues(alpha: 0.6),
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      ),
    );
  }
}

/// Avatar con brillo alrededor.
class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.4),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.7),
              blurRadius: 40,
              spreadRadius: 8,
            ),
          ],
        ),
        child: const CircleAvatar(
          radius: 52,
          backgroundColor: Colors.white,
          child: Text(
            'Y',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 48,
              fontWeight: FontWeight.w700,
              color: Colores.texto,
            ),
          ),
        ),
      ),
    );
  }
}
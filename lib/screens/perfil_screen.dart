import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/temas_provider.dart';
import '../theme/app_tema.dart';
import '../utils/registro_rebuilds.dart';
import '../widgets/efectos.dart';
import 'lista_screen.dart';
import '../providers/configuracion_provider.dart';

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
        child: Stack(
          children: [
            ListView(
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
                const SizedBox(height: 12),
                const Aparecer(orden: 3, child: _ResumenRepasos()),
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
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                icon: const Icon(Icons.palette),
                onPressed: () =>
                    context.read<ConfiguracionProvider>().cambiarTema(),
              ),
            ),
          ]
        ),
      ),
    );
  } //build
}

/// Progreso de temas completados.
/// Usa select: solo se reconstruye si cambian los completados o el total,
/// y no cuando cambian los repasos.
class _ResumenProgreso extends StatelessWidget {
  const _ResumenProgreso();

  @override
  Widget build(BuildContext context) {
    registrarReconstruccion('progreso del perfil (select)');
    final completados =
        context.select<TemasProvider, int>((p) => p.completados);
    final total = context.select<TemasProvider, int>((p) => p.total);
    final progreso = total == 0 ? 0.0 : completados / total;

    return TarjetaVidrio(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Mi progreso',
              style: TextStyle(color: Colores.textoSuave)),
          const SizedBox(height: 8),
          Text(
            '$completados de $total temas completados',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progreso,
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

/// Total de repasos.
/// Usa Selector: solo se reconstruye cuando cambian los repasos totales.
class _ResumenRepasos extends StatelessWidget {
  const _ResumenRepasos();

  @override
  Widget build(BuildContext context) {
    return Selector<TemasProvider, int>(
      selector: (_, provider) => provider.repasosTotales,
      builder: (context, repasos, _) {
        registrarReconstruccion('repasos del perfil (Selector)');
        return TarjetaVidrio(
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Repasos totales',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                '$repasos',
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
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
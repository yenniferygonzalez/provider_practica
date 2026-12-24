import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_tema.dart';
import 'package:provider/provider.dart';
import '../providers/configuracion_provider.dart';

/// Fondo degradado de rosa a crema, común a todas las pantallas.
class Fondo extends StatelessWidget {
  const Fondo({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final azul = context.select<ConfiguracionProvider, bool>((c) => c.temaAzul);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: azul
              ? const [Color(0xFF5E9CFF), Color(0xFF8CC4FF), Color(0xFFC4E2FF), Color(0xFFF0F8FF)]
              : const [Colores.rosa, Colores.naranja, Colores.durazno, Colores.crema],
          stops: const [0, 0.35, 0.7, 1],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

/// Tarjeta translúcida con desenfoque (efecto vidrio).
class TarjetaVidrio extends StatelessWidget {
  const TarjetaVidrio({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.6),
                Colors.white.withValues(alpha: 0.25),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Etiqueta pequeña de estado (por ejemplo, "Pendiente").
class Etiqueta extends StatelessWidget {
  const Etiqueta({
    super.key,
    required this.texto,
    required this.fondo,
    required this.color,
  });

  final String texto;
  final Color fondo;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Animación de entrada: el contenido aparece y sube un poco.
class Aparecer extends StatelessWidget {
  const Aparecer({super.key, required this.child, this.orden = 0});

  final Widget child;
  final int orden;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + orden * 150),
      curve: Curves.easeOutCubic,
      builder: (context, valor, hijo) => Opacity(
        opacity: valor,
        child: Transform.translate(
          offset: Offset(0, 30 * (1 - valor)),
          child: hijo,
        ),
      ),
      child: child,
    );
  }
}
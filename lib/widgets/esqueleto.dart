import 'package:flutter/material.dart';
import 'efectos.dart';

/// Desplaza el degradado horizontalmente para crear el efecto de brillo.
class _DeslizarGradiente extends GradientTransform {
  const _DeslizarGradiente(this.porcentaje);

  final double porcentaje;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * porcentaje, 0, 0);
  }
}

/// Aplica un brillo animado a todo lo que contiene (efecto esqueleto).
/// Los hijos deben ser bloques opacos: el brillo se pinta sobre su forma.
class Esqueleto extends StatefulWidget {
  const Esqueleto({super.key, required this.child});

  final Widget child;

  @override
  State<Esqueleto> createState() => _EsqueletoState();
}

class _EsqueletoState extends State<Esqueleto>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controlador = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controlador.dispose(); // libera la animación
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controlador,
      child: widget.child,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (bounds) => LinearGradient(
          colors: const [Color(0xFFD2C4D2), Colors.white, Color(0xFFD2C4D2)],
          stops: const [0.35, 0.5, 0.65],
          transform: _DeslizarGradiente(_controlador.value * 2 - 1),
        ).createShader(bounds),
        child: child,
      ),
    );
  }
}

/// Rectángulo redondeado que representa un texto o una imagen que aún no carga.
class BloqueEsqueleto extends StatelessWidget {
  const BloqueEsqueleto({
    super.key,
    this.ancho,
    this.alto = 14,
    this.radio = 8,
  });

  final double? ancho;
  final double alto;
  final double radio;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(radio),
      ),
    );
  }
}

/// Esqueleto de la lista de temas: imita la tarjeta de un tema.
class EsqueletoListaTemas extends StatelessWidget {
  const EsqueletoListaTemas({super.key, this.cantidad = 4});

  final int cantidad;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < cantidad; i++) const _TarjetaEsqueletoTema(),
      ],
    );
  }
}

class _TarjetaEsqueletoTema extends StatelessWidget {
  const _TarjetaEsqueletoTema();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TarjetaVidrio(
        padding: EdgeInsets.all(16),
        // El esqueleto va dentro de la tarjeta para que el brillo
        // solo se aplique a los bloques y no al vidrio.
        child: Esqueleto(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BloqueEsqueleto(ancho: 24, alto: 24, radio: 6),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BloqueEsqueleto(ancho: 80, alto: 16, radio: 20),
                    SizedBox(height: 10),
                    BloqueEsqueleto(ancho: 170, alto: 18),
                    SizedBox(height: 8),
                    BloqueEsqueleto(ancho: 130, alto: 12),
                    SizedBox(height: 10),
                    BloqueEsqueleto(ancho: 110, alto: 14),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Esqueleto de la lista de temas sugeridos.
class EsqueletoListaSugeridos extends StatelessWidget {
  const EsqueletoListaSugeridos({super.key, this.cantidad = 8});

  final int cantidad;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < cantidad; i++)
          _TarjetaEsqueletoSugerido(ancho: 140.0 + (i % 3) * 40),
      ],
    );
  }
}

class _TarjetaEsqueletoSugerido extends StatelessWidget {
  const _TarjetaEsqueletoSugerido({required this.ancho});

  final double ancho;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TarjetaVidrio(
        padding: const EdgeInsets.fromLTRB(20, 18, 12, 18),
        child: Esqueleto(
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BloqueEsqueleto(ancho: ancho, alto: 18),
                ),
              ),
              const SizedBox(width: 16),
              const BloqueEsqueleto(ancho: 40, alto: 40, radio: 20),
            ],
          ),
        ),
      ),
    );
  }
}
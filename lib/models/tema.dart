class Tema {
  Tema(this.titulo, this.detalle, {this.completado = false, this.repasos = 0});

  final String titulo;
  final String detalle;
  bool completado;
  int repasos;
}
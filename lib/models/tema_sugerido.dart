/// Un tema sugerido que viene de la API.
class TemaSugerido {
  const TemaSugerido({required this.id, required this.nombre});

  final int id;
  final String nombre;

  /// Convierte un objeto del JSON en un TemaSugerido.
  factory TemaSugerido.fromJson(Map<String, dynamic> json) {
    return TemaSugerido(
      id: json['id'] as int,
      nombre: json['name'] as String,
    );
  }
}
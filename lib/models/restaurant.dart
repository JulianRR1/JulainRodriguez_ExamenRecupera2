class Restaurant {
  final String nombre;
  final String tipoCocina;
  final String direccion;
  final String horario;
  final String descripcion;
  final String imagen;
  final double calificacion;

  Restaurant({
    required this.nombre,
    required this.tipoCocina,
    required this.direccion,
    required this.horario,
    required this.descripcion,
    required this.imagen,
    required this.calificacion,
  });

  factory Restaurant.fromMap(Map<String, dynamic> m) {
    return Restaurant(
      nombre: m['nombre'] ?? '',
      tipoCocina: m['tipo_cocina'] ?? m['tipoCocina'] ?? '',
      direccion: m['direccion'] ?? '',
      horario: m['horario'] ?? '',
      descripcion: m['descripcion'] ?? '',
      imagen: m['imagen'] ?? '',
      calificacion: (m['calificacion'] is int) ? (m['calificacion'] as int).toDouble() : (m['calificacion'] ?? 0.0).toDouble(),
    );
  }
}

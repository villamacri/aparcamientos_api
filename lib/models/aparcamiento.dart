class Aparcamiento {
  final int id;
  final String tipo;
  final int plazas;
  final double latitud;
  final double longitud;

  Aparcamiento({
    required this.id,
    required this.tipo,
    required this.plazas,
    required this.latitud,
    required this.longitud,
  });

  // Método fábrica para crear un Aparcamiento desde el JSON
  factory Aparcamiento.fromJson(Map<String, dynamic> json) {
    return Aparcamiento(
      id: json['objectid'] ?? 0,
      tipo: json['tipo'] ?? 'Desconocido',
      plazas: json['numplazas'] ?? 0,
      // OJO: geo_point_2d puede venir nulo, hay que tener cuidado
      latitud: json['geo_point_2d']?['lat'] ?? 0.0,
      longitud: json['geo_point_2d']?['lon'] ?? 0.0,
    );
  }
}
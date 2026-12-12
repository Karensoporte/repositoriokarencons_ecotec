class SeguimientoTarea {
  final int id;
  final int tareaId;
  final String descripcion;
  final String estadoAnterior;
  final String estadoNuevo;
  final DateTime fecha;

  const SeguimientoTarea({
    required this.id,
    required this.tareaId,
    required this.descripcion,
    required this.estadoAnterior,
    required this.estadoNuevo,
    required this.fecha,
  });
  factory SeguimientoTarea.fromJson(Map<String, dynamic> json) {
    return SeguimientoTarea(
      id: json['id'] as int,
      tareaId: json['tareaId'] as int,
      descripcion: json['descripcion'] as String,
      estadoAnterior: json['estadoAnterior'] as String,
      estadoNuevo: json['estadoNuevo'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
    );
  }
  Map<String, dynamic> toJson() {
  return {
    'id': id,
    'tareaId': tareaId,
    'descripcion': descripcion,
    'estadoAnterior': estadoAnterior,
    'estadoNuevo': estadoNuevo,
    'fecha': fecha.toIso8601String(),
  };
}
}

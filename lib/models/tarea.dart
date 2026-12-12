
class Tarea {
  final int id;
  final int usuarioId;
  final String titulo;
  final String descripcion;
  final String estado;
  final String tipo;

  const Tarea({
    required this.id,
    required this.usuarioId,
    required this.titulo,
    required this.descripcion,
    required this.estado,
    this.tipo = 'General',
  });

  factory Tarea.fromJson(Map<String, dynamic> json) {
    final estadoJson = json['status'];

    String estado;

    if (estadoJson is String) {
      estado = estadoJson;
    } else {
      estado = (json['completed'] as bool? ?? false)
          ? 'Completada'
          : 'Pendiente';
    }

    return Tarea(
      id: json['id'] as int,
      usuarioId: json['userId'] as int? ?? 0,
      titulo: json['title'] as String? ?? 'Sin título',
      descripcion: json['description'] as String? ??
          'Tarea importada desde JSONPlaceholder',
      estado: estado,
      tipo: json['type'] as String? ?? 'General',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': usuarioId,
      'title': titulo,
      'description': descripcion,
      'status': estado,
      'type': tipo,
    };
  }

  Tarea copyWith({
    int? id,
    int? usuarioId,
    String? titulo,
    String? descripcion,
    String? estado,
    String? tipo,
  }) {
    return Tarea(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      estado: estado ?? this.estado,
      tipo: tipo ?? this.tipo,
    );
  }
}

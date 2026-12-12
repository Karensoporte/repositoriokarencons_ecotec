
class Usuario {
  final int id;
  final String nombre;
  final String correo;
  final String nombreUsuario;

  const Usuario({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.nombreUsuario,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] as int,
      nombre: json['name'] as String? ?? 'Sin nombre',
      correo: json['email'] as String? ?? 'Sin correo',
      nombreUsuario: json['username'] as String? ?? 'Sin usuario',
    );
    
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': nombre,
      'email': correo,
      'username': nombreUsuario,
    };
}
}
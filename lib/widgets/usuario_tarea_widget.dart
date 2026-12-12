import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../models/usuario.dart';
import 'tarjeta_tarea.dart';

class UsuarioTareaWidget extends StatelessWidget {
  final Tarea tarea;
  final Future<List<Usuario>> usuariosFuture;
  final VoidCallback onRetry;
  final VoidCallback onTap;

  const UsuarioTareaWidget({
    super.key,
    required this.tarea,
    required this.usuariosFuture,
    required this.onRetry,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Usuario>>(
      future: usuariosFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Card(
            child: ListTile(
              leading: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              title: Text('Cargando usuario...'),
            ),
          );
        }

        if (snapshot.hasError) {
          return Card(
            child: ListTile(
              title: const Text('No se pudo cargar el usuario'),
              trailing: IconButton(
                icon: const Icon(Icons.refresh),
                tooltip: 'Reintentar',
                onPressed: onRetry,
              ),
            ),
          );
        }

        final usuarios = snapshot.data ?? [];
        final coincidencias = usuarios.where(
          (usuario) => usuario.id == tarea.usuarioId,
        );

        final nombre = coincidencias.isNotEmpty
            ? coincidencias.first.nombre
            : 'Usuario no encontrado';

        return TarjetaTarea(tarea: tarea, nombreUsuario: nombre, onTap: onTap);
      },
    );
  }
}

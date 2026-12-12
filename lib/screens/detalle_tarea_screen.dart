
import 'package:flutter/material.dart';

import '../models/tarea.dart';

class DetalleTareaScreen extends StatelessWidget {
  final Tarea tarea;

  const DetalleTareaScreen({
    super.key,
    required this.tarea,
  });

  Color _colorEstado(String estado) {
    switch (estado) {
      case 'Completada':
        return Colors.green;
      case 'En proceso':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorEstado(tarea.estado);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de tarea'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 35,
                backgroundColor: color.withValues(alpha: 0.15),
                child: Icon(
                  Icons.assignment_outlined,
                  size: 35,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Título de la tarea',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              tarea.titulo,
              style: const TextStyle(fontSize: 20),
            ),
            const Divider(height: 32),
            const Text(
              'Descripción',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(tarea.descripcion),
            const Divider(height: 32),
            const Text(
              'Información general',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.tag),
              title: const Text('Identificador'),
              subtitle: Text(tarea.id.toString()),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Usuario asignado'),
              subtitle: Text('Usuario ${tarea.usuarioId}'),
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: const Text('Tipo de tarea'),
              subtitle: Text(tarea.tipo),
            ),
            ListTile(
              leading: Icon(Icons.flag_outlined, color: color),
              title: const Text('Estado'),
              subtitle: Text(
                tarea.estado,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

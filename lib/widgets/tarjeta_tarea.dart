import 'package:flutter/material.dart';

import '../models/tarea.dart';

class TarjetaTarea extends StatelessWidget {
  final Tarea tarea;
  final String nombreUsuario;
  final VoidCallback onTap;

  const TarjetaTarea({
    super.key,
    required this.tarea,
    required this.nombreUsuario,
    required this.onTap,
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
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: _colorEstado(tarea.estado).withValues(alpha: 0.15),
          child: Icon(
            tarea.estado == 'Completada'
                ? Icons.check
                : Icons.assignment_outlined,
            color: _colorEstado(tarea.estado),
          ),
        ),
        title: Text(
          tarea.titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('Usuario asignado: $nombreUsuario'),
        trailing: Text(
          tarea.estado,
          style: TextStyle(
            color: _colorEstado(tarea.estado),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

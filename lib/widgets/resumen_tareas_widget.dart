import 'package:flutter/material.dart';

import '../models/tarea.dart';

class ResumenTareasWidget extends StatelessWidget {
  final List<Tarea> tareas;

  const ResumenTareasWidget({super.key, required this.tareas});

  @override
  Widget build(BuildContext context) {
    final pendientes = tareas
        .where((tarea) => tarea.estado == 'Pendiente')
        .length;

    final enProceso = tareas
        .where((tarea) => tarea.estado == 'En proceso')
        .length;

    final completadas = tareas
        .where((tarea) => tarea.estado == 'Completada')
        .length;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumen de tareas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _Indicador(
                  titulo: 'Total',
                  cantidad: tareas.length,
                  color: Colors.blue,
                  icono: Icons.assignment,
                ),
                _Indicador(
                  titulo: 'Pendientes',
                  cantidad: pendientes,
                  color: Colors.orange,
                  icono: Icons.pending_actions,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _Indicador(
                  titulo: 'En proceso',
                  cantidad: enProceso,
                  color: Colors.deepPurple,
                  icono: Icons.autorenew,
                ),
                _Indicador(
                  titulo: 'Completadas',
                  cantidad: completadas,
                  color: Colors.green,
                  icono: Icons.check_circle_outline,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Indicador extends StatelessWidget {
  final String titulo;
  final int cantidad;
  final Color color;
  final IconData icono;

  const _Indicador({
    required this.titulo,
    required this.cantidad,
    required this.color,
    required this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icono, color: color, size: 26),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$cantidad',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(titulo, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

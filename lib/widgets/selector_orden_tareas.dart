import 'package:flutter/material.dart';

import '../models/tarea.dart';

class SelectorOrdenTareas extends StatelessWidget {
  final bool ascendente;
  final ValueChanged<bool> onChanged;

  const SelectorOrdenTareas({
    super.key,
    required this.ascendente,
    required this.onChanged,
  });

  static void ordenar(List<Tarea> tareas, bool ascendente) {
    tareas.sort((a, b) {
      final resultado = a.titulo.toLowerCase().compareTo(
        b.titulo.toLowerCase(),
      );
      return ascendente ? resultado : -resultado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButtonFormField<bool>(
        initialValue: ascendente,
        decoration: const InputDecoration(
          labelText: 'Ordenar tareas',
          prefixIcon: Icon(Icons.sort_by_alpha),
          border: OutlineInputBorder(),
        ),
        items: const [
          DropdownMenuItem(value: true, child: Text('Título: A - Z')),
          DropdownMenuItem(value: false, child: Text('Título: Z - A')),
        ],
        onChanged: (valor) {
          if (valor != null) onChanged(valor);
        },
      ),
    );
  }
}

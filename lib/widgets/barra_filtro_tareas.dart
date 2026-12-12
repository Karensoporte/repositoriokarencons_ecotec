import 'package:flutter/material.dart';

import '../utils/filtro_tareas.dart';

/// Barra de búsqueda y chips de estado para la lista de tareas.
class BarraFiltroTareas extends StatelessWidget {
  final TextEditingController controlador;
  final String? estado;
  final Map<String, int> conteo;
  final int total;
  final int visibles;
  final ValueChanged<String> alCambiarTexto;
  final ValueChanged<String?> alCambiarEstado;
  final VoidCallback alLimpiar;

  const BarraFiltroTareas({
    super.key,
    required this.controlador,
    required this.estado,
    required this.conteo,
    required this.total,
    required this.visibles,
    required this.alCambiarTexto,
    required this.alCambiarEstado,
    required this.alLimpiar,
  });

  @override
  Widget build(BuildContext context) {
    final hayTexto = controlador.text.isNotEmpty;
    final hayFiltro = controlador.text.trim().isNotEmpty || estado != null;
    final opciones = <String?>[null, ...estadosTarea];

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controlador,
            onChanged: alCambiarTexto,
            decoration: InputDecoration(
              hintText: 'Buscar por título o descripción',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: hayTexto
                  ? IconButton(
                      onPressed: alLimpiar,
                      tooltip: 'Limpiar búsqueda',
                      icon: const Icon(Icons.close),
                    )
                  : null,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final opcion in opciones)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        opcion == null
                            ? 'Todas ($total)'
                            : '$opcion (${conteo[opcion] ?? 0})',
                      ),
                      selected: estado == opcion,
                      onSelected: (_) => alCambiarEstado(opcion),
                    ),
                  ),
              ],
            ),
          ),
          if (hayFiltro)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Mostrando $visibles de $total tareas',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}

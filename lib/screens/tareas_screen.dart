
import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../services/api_service.dart';
import '../services/almacenamiento_service.dart';
import '../utils/filtro_tareas.dart';
import '../widgets/barra_filtro_tareas.dart';
import 'detalle_tarea_screen.dart';
import 'formulario_tarea_screen.dart';

class TareasScreen extends StatefulWidget {
  final ApiService apiService;
  final AlmacenamientoService almacenamientoService;

  const TareasScreen({
    super.key,
    this.apiService = const ApiService(),
    this.almacenamientoService = const AlmacenamientoService(),
  });

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {
  late Future<List<Tarea>> _tareasFuture;
  final TextEditingController _buscador = TextEditingController();
  String _texto = '';
  String? _estado;

  @override
  void initState() {
    super.initState();
    _cargarTareas();
  }

  @override
  void dispose() {
    _buscador.dispose();
    super.dispose();
  }

  Future<List<Tarea>> _obtenerTareas() async {
    final tareasGuardadas =
        await widget.almacenamientoService.obtenerTareas();

    if (tareasGuardadas.isNotEmpty) {
      return tareasGuardadas;
    }

    final tareasApi = await widget.apiService.obtenerTareas();

    await widget.almacenamientoService.guardarTareas(tareasApi);

    return tareasApi;
  }

  void _cargarTareas() {
    _tareasFuture = _obtenerTareas();
  }

  Future<void> _abrirFormulario() async {
  final resultado = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => FormularioTareaScreen(
        apiService: widget.apiService,
        almacenamientoService: widget.almacenamientoService,
      ),
    ),
  );

  if (resultado == true && mounted) {
    setState(_cargarTareas);
  }
}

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
    return Scaffold(
      appBar: AppBar(
          title: const Text('Gestión de tareas'),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: _abrirFormulario,
              tooltip: 'Nueva tarea',
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      body: FutureBuilder<List<Tarea>>(
        future: _tareasFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 55,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 12),
                  const Text('No se pudieron cargar las tareas'),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(_cargarTareas);
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final tareas = snapshot.data ?? [];

          if (tareas.isEmpty) {
            return const Center(
              child: Text('No hay tareas disponibles'),
            );
          }

          final visibles = filtrarTareas(tareas, texto: _texto, estado: _estado);

          return Column(
            children: [
              BarraFiltroTareas(
                controlador: _buscador,
                estado: _estado,
                conteo: contarPorEstado(tareas),
                total: tareas.length,
                visibles: visibles.length,
                alCambiarTexto: (texto) => setState(() => _texto = texto),
                alCambiarEstado: (estado) => setState(() => _estado = estado),
                alLimpiar: () {
                  _buscador.clear();
                  setState(() => _texto = '');
                },
              ),
              Expanded(
                child: visibles.isEmpty
                    ? const Center(
                        child: Text('Ninguna tarea coincide con la búsqueda'),
                      )
                    : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: visibles.length,
                      itemBuilder: (context, index) {
                        final tarea = visibles[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            onTap: () async {
                              final resultado = await Navigator.push<bool>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetalleTareaScreen(
                                    tarea: tarea,
                                    apiService: widget.apiService,
                                    almacenamientoService: widget.almacenamientoService,
                                  ),
                                ),
                              );
                                if (resultado == true && mounted) {
                                  setState(_cargarTareas);
                                  }
                            },
                            leading: CircleAvatar(
                              backgroundColor:
                                  _colorEstado(tarea.estado).withValues(alpha: 0.15),
                              child: Icon(
                                tarea.estado == 'Completada'
                                    ? Icons.check
                                    : Icons.assignment_outlined,
                                color: _colorEstado(tarea.estado),
                              ),
                            ),
                            title: Text(
                              tarea.titulo,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'Usuario asignado: ${tarea.usuarioId}',
                            ),
                            trailing: Text(
                              tarea.estado,
                              style: TextStyle(
                                color: _colorEstado(tarea.estado),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    )
              ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../widgets/usuario_tarea_widget.dart';
import '../widgets/resumen_tareas_widget.dart';
import '../models/tarea.dart';
import '../services/api_service.dart';
import '../services/almacenamiento_service.dart';
import 'detalle_tarea_screen.dart';
import '../models/usuario.dart';
import 'formulario_tarea_screen.dart';
import '../widgets/selector_orden_tareas.dart';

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
  late Future<List<Usuario>> _usuariosFuture;
  String _filtroEstado = 'Todas';
  bool _ordenAscendente = true;
  final TextEditingController _busquedaController = TextEditingController();

  String _busqueda = '';

  @override
  void initState() {
    super.initState();
    _cargarTareas();
    _usuariosFuture = widget.apiService.obtenerUsuarios();
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  Future<List<Tarea>> _obtenerTareas() async {
    final tareasGuardadas = await widget.almacenamientoService.obtenerTareas();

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

  void _reintentarUsuarios() {
    setState(() {
      _usuariosFuture = widget.apiService.obtenerUsuarios();
    });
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
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 55, color: Colors.red),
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
          final tareasPorEstado = _filtroEstado == 'Todas'
              ? tareas
              : tareas.where((tarea) => tarea.estado == _filtroEstado).toList();
          final textoBusqueda = _busqueda.toLowerCase().trim();

          final tareasFiltradas = tareasPorEstado.where((tarea) {
            return tarea.titulo.toLowerCase().contains(textoBusqueda) ||
                tarea.descripcion.toLowerCase().contains(textoBusqueda);
          }).toList();
          tareasFiltradas.sort((a, b) {
            final resultado = a.titulo.toLowerCase().compareTo(
              b.titulo.toLowerCase(),
            );
            return _ordenAscendente ? resultado : -resultado;
          });
          if (tareas.isEmpty) {
            return const Center(child: Text('No hay tareas disponibles'));
          }
          return Column(
            children: [
              ResumenTareasWidget(tareas: tareas),
              SelectorOrdenTareas(
                ascendente: _ordenAscendente,
                onChanged: (valor) {
                  setState(() {
                    _ordenAscendente = valor;
                  });
                },
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _busquedaController,
                  decoration: InputDecoration(
                    hintText: 'Buscar tarea por título o descripción',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _busqueda.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _busquedaController.clear();
                              setState(() {
                                _busqueda = '';
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (valor) {
                    setState(() {
                      _busqueda = valor;
                    });
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  children: ['Todas', 'Pendiente', 'En proceso', 'Completada']
                      .map((estado) {
                        return ChoiceChip(
                          label: Text(estado),
                          selected: _filtroEstado == estado,
                          onSelected: (seleccionado) {
                            if (seleccionado) {
                              setState(() {
                                _filtroEstado = estado;
                              });
                            }
                          },
                        );
                      })
                      .toList(),
                ),
              ),
              Expanded(
                child: tareasFiltradas.isEmpty
                    ? const Center(child: Text('No hay tareas con este estado'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: tareasFiltradas.length,
                        itemBuilder: (context, index) {
                          final tarea = tareasFiltradas[index];

                          return UsuarioTareaWidget(
                            tarea: tarea,
                            usuariosFuture: _usuariosFuture,
                            onRetry: _reintentarUsuarios,
                            onTap: () async {
                              final resultado = await Navigator.push<bool>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetalleTareaScreen(
                                    tarea: tarea,
                                    apiService: widget.apiService,
                                    almacenamientoService:
                                        widget.almacenamientoService,
                                  ),
                                ),
                              );

                              if (resultado == true && mounted) {
                                setState(_cargarTareas);
                              }
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

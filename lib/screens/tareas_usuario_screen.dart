import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../models/usuario.dart';
import '../services/almacenamiento_service.dart';
import '../services/api_service.dart';
import '../utils/tareas_por_usuario.dart';
import '../widgets/resumen_tareas_widget.dart';
import '../widgets/tarjeta_tarea.dart';
import 'detalle_tarea_screen.dart';

/// Muestra las tareas asignadas a un usuario y cuántas tiene en cada estado.
class TareasUsuarioScreen extends StatefulWidget {
  final Usuario usuario;
  final ApiService apiService;
  final AlmacenamientoService almacenamientoService;

  const TareasUsuarioScreen({
    super.key,
    required this.usuario,
    this.apiService = const ApiService(),
    this.almacenamientoService = const AlmacenamientoService(),
  });

  @override
  State<TareasUsuarioScreen> createState() => _TareasUsuarioScreenState();
}

class _TareasUsuarioScreenState extends State<TareasUsuarioScreen> {
  late Future<List<Tarea>> _tareasFuture;

  @override
  void initState() {
    super.initState();
    _cargarTareas();
  }

  /// Igual que la lista de tareas: usa las guardadas en el teléfono, así se
  /// ven los cambios hechos en la app, y si no hay las pide a la API.
  Future<List<Tarea>> _obtenerTareas() async {
    final guardadas = await widget.almacenamientoService.obtenerTareas();
    if (guardadas.isNotEmpty) {
      return guardadas;
    }
    final tareasApi = await widget.apiService.obtenerTareas();
    await widget.almacenamientoService.guardarTareas(tareasApi);
    return tareasApi;
  }

  void _cargarTareas() {
    _tareasFuture = _obtenerTareas();
  }

  Future<void> _abrirDetalle(Tarea tarea) async {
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
  }

  @override
  Widget build(BuildContext context) {
    final usuario = widget.usuario;

    return Scaffold(
      appBar: AppBar(title: Text(usuario.nombre), centerTitle: true),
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
                    onPressed: () => setState(_cargarTareas),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final tareas = tareasDelUsuario(snapshot.data ?? [], usuario.id);

          return Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  child: Text(
                    usuario.nombre.isNotEmpty
                        ? usuario.nombre[0].toUpperCase()
                        : '?',
                  ),
                ),
                title: Text('@${usuario.nombreUsuario}'),
                subtitle: Text(usuario.correo),
              ),
              ResumenTareasWidget(tareas: tareas),
              Expanded(
                child: tareas.isEmpty
                    ? const Center(
                        child: Text('Este usuario no tiene tareas asignadas'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: tareas.length,
                        itemBuilder: (context, index) {
                          final tarea = tareas[index];
                          return TarjetaTarea(
                            tarea: tarea,
                            nombreUsuario: usuario.nombre,
                            onTap: () => _abrirDetalle(tarea),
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

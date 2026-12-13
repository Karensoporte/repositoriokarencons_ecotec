import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../models/usuario.dart';
import '../services/api_service.dart';
import '../services/almacenamiento_service.dart';
import 'formulario_tarea_screen.dart';
import '../models/seguimiento_tarea.dart';

class DetalleTareaScreen extends StatefulWidget {
  final Tarea tarea;
  final ApiService apiService;
  final AlmacenamientoService almacenamientoService;

  const DetalleTareaScreen({
    super.key,
    required this.tarea,
    this.apiService = const ApiService(),
    this.almacenamientoService = const AlmacenamientoService(),
  });
  @override
  State<DetalleTareaScreen> createState() => _DetalleTareaScreenState();
}

class _DetalleTareaScreenState extends State<DetalleTareaScreen> {
  late Tarea _tarea;
  late final Future<List<Usuario>> _usuariosFuture;

  Future<List<Usuario>> _obtenerUsuarios() async {
    try {
      return await widget.apiService.obtenerUsuarios();
    } catch (_) {
      return widget.almacenamientoService.obtenerUsuarios();
    }
  }

  Future<List<SeguimientoTarea>> _obtenerHistorial() async {
    final seguimientos = await widget.almacenamientoService
        .obtenerSeguimientos();

    final historial = seguimientos
        .where((seguimiento) => seguimiento.tareaId == _tarea.id)
        .toList();

    historial.sort((a, b) => b.fecha.compareTo(a.fecha));

    return historial;
  }

  @override
  void initState() {
    super.initState();
    _tarea = widget.tarea;
    _usuariosFuture = _obtenerUsuarios();
  }

  Future<void> _editarTarea() async {
    final resultado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioTareaScreen(
          tarea: _tarea,
          apiService: widget.apiService,
          almacenamientoService: widget.almacenamientoService,
        ),
      ),
    );

    if (resultado == true && mounted) {
      final tareas = await widget.almacenamientoService.obtenerTareas();
      if (!mounted) return;
      final tareaActualizada = tareas.firstWhere(
        (tarea) => tarea.id == _tarea.id,
      );

      setState(() {
        _tarea = tareaActualizada;
      });
      Navigator.pop(context, true);
    }
  }

  Future<void> _eliminarTarea() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: const Text('¿Estás seguro de que deseas eliminar esta tarea?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar != true || !mounted) return;

    await widget.almacenamientoService.eliminarTarea(_tarea.id);

    if (!mounted) return;

    Navigator.pop(context, true);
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
    final color = _colorEstado(_tarea.estado);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de tarea'),
        actions: [
          IconButton(
            onPressed: _editarTarea,
            icon: const Icon(Icons.edit),
            tooltip: 'Editar tarea',
          ),
          IconButton(
            onPressed: _eliminarTarea,
            icon: const Icon(Icons.delete),
            tooltip: 'Eliminar tarea',
          ),
        ],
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
                child: Icon(Icons.assignment_outlined, size: 35, color: color),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Título de la tarea',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(_tarea.titulo, style: const TextStyle(fontSize: 20)),
            const Divider(height: 32),
            const Text(
              'Descripción',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(_tarea.descripcion),
            const Divider(height: 32),
            const Text(
              'Información general',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.tag),
              title: const Text('Identificador'),
              subtitle: Text(_tarea.id.toString()),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Usuario asignado'),
              subtitle: FutureBuilder<List<Usuario>>(
                future: _usuariosFuture,
                builder: (context, snapshot) {
                  final coincidencias = (snapshot.data ?? <Usuario>[]).where(
                    (usuario) => usuario.id == _tarea.usuarioId,
                  );

                  return Text(
                    coincidencias.isNotEmpty
                        ? coincidencias.first.nombre
                        : 'Usuario ${_tarea.usuarioId}',
                  );
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: const Text('Tipo de tarea'),
              subtitle: Text(_tarea.tipo),
            ),
            ListTile(
              leading: Icon(Icons.flag_outlined, color: color),
              title: const Text('Estado'),
              subtitle: Text(
                _tarea.estado,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(height: 32),

            const Text(
              'Historial de seguimiento',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),

            FutureBuilder<List<SeguimientoTarea>>(
              future: _obtenerHistorial(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Text('No se pudo cargar el historial.');
                }

                final historial = snapshot.data ?? [];

                if (historial.isEmpty) {
                  return const Text('Esta tarea todavía no tiene seguimiento.');
                }

                return Column(
                  children: historial.map((seguimiento) {
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.history),
                        title: Text(seguimiento.descripcion),
                        subtitle: Text(
                          '${seguimiento.estadoAnterior} → ${seguimiento.estadoNuevo}\n'
                          '${seguimiento.fecha.toLocal()}',
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

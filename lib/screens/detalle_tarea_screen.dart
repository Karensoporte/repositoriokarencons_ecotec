
import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../services/api_service.dart';
import '../services/almacenamiento_service.dart';
import 'formulario_tarea_screen.dart';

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
  State<DetalleTareaScreen> createState() =>
      _DetalleTareaScreenState();
}
class _DetalleTareaScreenState extends State<DetalleTareaScreen> {
  late Tarea _tarea;
    @override
  void initState() {
    super.initState();
    _tarea = widget.tarea;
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
              _tarea.titulo,
              style: const TextStyle(fontSize: 20),
            ),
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
              subtitle: Text('Usuario ${_tarea.usuarioId}'),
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

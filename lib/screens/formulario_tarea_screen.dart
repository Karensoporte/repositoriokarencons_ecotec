import 'package:flutter/material.dart';

import '../models/tarea.dart';
import '../models/usuario.dart';
import '../services/api_service.dart';
import '../services/almacenamiento_service.dart';
import '../widgets/campo_texto_tarea.dart';
import '../widgets/selector_usuario.dart';
import '../widgets/selector_opcion_tarea.dart';
import '../models/seguimiento_tarea.dart';

class FormularioTareaScreen extends StatefulWidget {
  final ApiService apiService;
  final AlmacenamientoService almacenamientoService;
  final Tarea? tarea;

  const FormularioTareaScreen({
    super.key,
    this.apiService = const ApiService(),
    this.almacenamientoService = const AlmacenamientoService(),
    this.tarea,
  });

  @override
  State<FormularioTareaScreen> createState() => _FormularioTareaScreenState();
}

class _FormularioTareaScreenState extends State<FormularioTareaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titulo = TextEditingController();
  final _descripcion = TextEditingController();

  List<Usuario> _usuarios = [];
  int? _usuarioId;
  String _tipo = 'General';
  String _estado = 'Pendiente';
  bool _cargando = true;
  bool _guardando = false;

  bool get _esEdicion => widget.tarea != null;

  @override
  void initState() {
    super.initState();
    if (widget.tarea != null) {
      _titulo.text = widget.tarea!.titulo;
      _descripcion.text = widget.tarea!.descripcion;
      _usuarioId = widget.tarea!.usuarioId;
      _tipo = widget.tarea!.tipo;
      _estado = widget.tarea!.estado;
    }
    _cargarUsuarios();
  }

  @override
  void dispose() {
    _titulo.dispose();
    _descripcion.dispose();
    super.dispose();
  }

  Future<void> _cargarUsuarios() async {
    List<Usuario> usuarios = [];

    try {
      usuarios = await widget.apiService.obtenerUsuarios();

      if (usuarios.isNotEmpty) {
        await widget.almacenamientoService.guardarUsuarios(usuarios);
      }
    } catch (_) {
      usuarios = await widget.almacenamientoService.obtenerUsuarios();
    }

    if (!mounted) return;

    setState(() {
      _usuarios = usuarios;

      _usuarioId = widget.tarea != null
          ? widget.tarea!.usuarioId
          : (usuarios.isEmpty ? null : usuarios.first.id);

      _cargando = false;
    });

    if (usuarios.isEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No hay usuarios disponibles. Conéctate a Internet para cargarlos.',
          ),
        ),
      );
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate() || _usuarioId == null) return;

    setState(() => _guardando = true);

    try {
      final tarea = Tarea(
        id:
            widget.tarea?.id ??
            await widget.almacenamientoService.obtenerSiguienteId(),
        usuarioId: _usuarioId!,
        titulo: _titulo.text.trim(),
        descripcion: _descripcion.text.trim(),
        estado: _estado,
        tipo: _tipo,
      );

      if (widget.tarea == null) {
        await widget.almacenamientoService.agregarTarea(tarea);
      } else {
        await widget.almacenamientoService.actualizarTarea(tarea);

        if (widget.tarea!.estado != tarea.estado) {
          final seguimiento = SeguimientoTarea(
            id: await widget.almacenamientoService
                .obtenerSiguienteIdSeguimiento(),
            tareaId: tarea.id,
            descripcion: 'Se actualizó el estado de la tarea',
            estadoAnterior: widget.tarea!.estado,
            estadoNuevo: tarea.estado,
            fecha: DateTime.now(),
          );

          await widget.almacenamientoService.agregarSeguimiento(seguimiento);
        }
      }

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo guardar la tarea.')),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_esEdicion ? 'Editar tarea' : 'Nueva tarea')),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _construirFormulario(),
    );
  }

  Widget _construirFormulario() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CampoTextoTarea(
              controller: _titulo,
              etiqueta: 'Título',
              longitudMinima: 3,
            ),
            const SizedBox(height: 18),
            CampoTextoTarea(
              controller: _descripcion,
              etiqueta: 'Descripción',
              maxLineas: 4,
              longitudMinima: 5,
            ),
            const SizedBox(height: 18),
            SelectorUsuario(
              usuarios: _usuarios,
              usuarioSeleccionado: _usuarioId,
              onChanged: (valor) => setState(() => _usuarioId = valor),
            ),
            const SizedBox(height: 18),
            SelectorOpcionTarea(
              etiqueta: 'Tipo de tarea',
              valor: _tipo,
              opciones: const ['General', 'Visita'],
              onChanged: (valor) {
                if (valor != null) setState(() => _tipo = valor);
              },
            ),
            const SizedBox(height: 18),
            SelectorOpcionTarea(
              etiqueta: _esEdicion ? 'Estado' : 'Estado inicial',
              valor: _estado,
              opciones: const ['Pendiente', 'En proceso', 'Completada'],
              onChanged: (valor) {
                if (valor != null) setState(() => _estado = valor);
              },
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _guardando || _usuarios.isEmpty ? null : _guardar,
                icon: const Icon(Icons.save_outlined),
                label: Text(_guardando ? 'Guardando...' : 'Guardar tarea'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarea.dart';
import '../models/seguimiento_tarea.dart';
import '../models/usuario.dart';

class AlmacenamientoService {
  const AlmacenamientoService();

  static const String _claveTareas = 'tareas_guardadas';
  static const String _claveSeguimientos = 'seguimientos_guardados';
  static const String _claveUsuarios = 'usuarios_guardados';
  Future<void> guardarTareas(List<Tarea> tareas) async {
    final preferencias = await SharedPreferences.getInstance();

    final datos = tareas.map((tarea) => tarea.toJson()).toList();

    await preferencias.setString(
      _claveTareas,
      jsonEncode(datos),
    );
  }

Future<void> guardarUsuarios(List<Usuario> usuarios) async {
  final preferencias = await SharedPreferences.getInstance();

  final datos = usuarios.map((usuario) => usuario.toJson()).toList();

  await preferencias.setString(
    _claveUsuarios,
    jsonEncode(datos),
  );
}

Future<List<Usuario>> obtenerUsuarios() async {
  final preferencias = await SharedPreferences.getInstance();

  final datosGuardados = preferencias.getString(_claveUsuarios);

  if (datosGuardados == null) {
    return [];
  }

  final List<dynamic> datos = jsonDecode(datosGuardados);

  return datos.map((json) => Usuario.fromJson(json)).toList();
}

  Future<void> guardarSeguimientos(
  List<SeguimientoTarea> seguimientos,
) async {
  final preferencias = await SharedPreferences.getInstance();

  final datos = seguimientos
      .map((seguimiento) => seguimiento.toJson())
      .toList();

  await preferencias.setString(
    _claveSeguimientos,
    jsonEncode(datos),
  );
}
Future<List<SeguimientoTarea>> obtenerSeguimientos() async {
  final preferencias = await SharedPreferences.getInstance();

  final datosGuardados = preferencias.getString(_claveSeguimientos);

  if (datosGuardados == null) {
    return [];
  }

  final List<dynamic> datos = jsonDecode(datosGuardados);

  return datos
      .map((json) => SeguimientoTarea.fromJson(json))
      .toList();
}

  Future<List<Tarea>> obtenerTareas() async {
    final preferencias = await SharedPreferences.getInstance();

    final datosGuardados = preferencias.getString(_claveTareas);

    if (datosGuardados == null) {
      return [];
    }

    final List<dynamic> datos = jsonDecode(datosGuardados);

    return datos
        .map((json) => Tarea.fromJson(json))
        .toList();
  }
  Future<void> agregarSeguimiento(
  SeguimientoTarea nuevoSeguimiento,
) async {
  final seguimientos = await obtenerSeguimientos();

  seguimientos.insert(0, nuevoSeguimiento);

  await guardarSeguimientos(seguimientos);
}
Future<int> obtenerSiguienteIdSeguimiento() async {
  final seguimientos = await obtenerSeguimientos();

  if (seguimientos.isEmpty) {
    return 1;
  }

  final mayorId = seguimientos
      .map((seguimiento) => seguimiento.id)
      .reduce((a, b) => a > b ? a : b);

  return mayorId + 1;
}
  Future<int> obtenerSiguienteId() async {
    final tareas = await obtenerTareas();

    if (tareas.isEmpty) {
      return 1;
    }

    final mayorId = tareas
        .map((tarea) => tarea.id)
        .reduce((a, b) => a > b ? a : b);

    return mayorId + 1;
  }

  Future<void> agregarTarea(Tarea nuevaTarea) async {
    final tareas = await obtenerTareas();

    tareas.insert(0, nuevaTarea);

    await guardarTareas(tareas);
  }

  Future<void> actualizarTarea(Tarea tareaActualizada) async {
    final tareas = await obtenerTareas();

    final indice = tareas.indexWhere(
      (tarea) => tarea.id == tareaActualizada.id,
    );

    if (indice == -1) {
      return;
    }

    tareas[indice] = tareaActualizada;

    await guardarTareas(tareas);
  }

Future<void> eliminarTarea(int id) async {
  final tareas = await obtenerTareas();
  tareas.removeWhere((tarea) => tarea.id == id);
  await guardarTareas(tareas);

  final seguimientos = await obtenerSeguimientos();
  seguimientos.removeWhere((seguimiento) => seguimiento.tareaId == id);
  await guardarSeguimientos(seguimientos);
}

  Future<void> eliminarTareasGuardadas() async {
    final preferencias = await SharedPreferences.getInstance();

    await preferencias.remove(_claveTareas);
  }
}

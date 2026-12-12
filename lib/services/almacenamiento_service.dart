
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarea.dart';

class AlmacenamientoService {
  const AlmacenamientoService();

  static const String _claveTareas = 'tareas_guardadas';

  Future<void> guardarTareas(List<Tarea> tareas) async {
    final preferencias = await SharedPreferences.getInstance();

    final datos = tareas.map((tarea) => tarea.toJson()).toList();

    await preferencias.setString(
      _claveTareas,
      jsonEncode(datos),
    );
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
  }

  Future<void> eliminarTareasGuardadas() async {
    final preferencias = await SharedPreferences.getInstance();

    await preferencias.remove(_claveTareas);
  }
}

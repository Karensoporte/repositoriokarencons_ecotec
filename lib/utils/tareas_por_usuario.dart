import '../models/tarea.dart';

/// Orden en que se muestran los estados: primero lo que falta hacer.
const List<String> ordenEstados = ['Pendiente', 'En proceso', 'Completada'];

/// Devuelve las tareas asignadas al usuario: primero las pendientes, luego
/// las que están en proceso y al final las completadas. Una tarea con otro
/// estado va al final. Dentro de cada estado se mantiene el orden que traía
/// la lista, y la lista original no se modifica.
List<Tarea> tareasDelUsuario(List<Tarea> tareas, int usuarioId) {
  final delUsuario = tareas
      .where((tarea) => tarea.usuarioId == usuarioId)
      .toList();

  final resultado = <Tarea>[];
  for (final estado in ordenEstados) {
    resultado.addAll(delUsuario.where((tarea) => tarea.estado == estado));
  }
  resultado.addAll(
    delUsuario.where((tarea) => !ordenEstados.contains(tarea.estado)),
  );
  return resultado;
}

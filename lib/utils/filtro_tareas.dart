import '../models/tarea.dart';

/// Estados posibles de una tarea, en el orden en que los muestro.
const estadosTarea = ['Pendiente', 'En proceso', 'Completada'];

const _tildes = {
  'á': 'a',
  'é': 'e',
  'í': 'i',
  'ó': 'o',
  'ú': 'u',
  'ü': 'u',
};

/// Quito las tildes para que "reunion" encuentre "Reunión".
String normalizarTexto(String texto) {
  var resultado = texto.trim().toLowerCase();
  _tildes.forEach((conTilde, sinTilde) {
    resultado = resultado.replaceAll(conTilde, sinTilde);
  });
  return resultado;
}

/// Filtra por estado (nulo = todas) y por texto en título o descripción.
/// Conserva el orden original de la lista.
List<Tarea> filtrarTareas(
  List<Tarea> tareas, {
  String texto = '',
  String? estado,
}) {
  final busqueda = normalizarTexto(texto);

  return tareas.where((tarea) {
    if (estado != null && tarea.estado != estado) {
      return false;
    }
    if (busqueda.isEmpty) {
      return true;
    }
    return normalizarTexto(tarea.titulo).contains(busqueda) ||
        normalizarTexto(tarea.descripcion).contains(busqueda);
  }).toList();
}

/// Cuenta las tareas de cada estado; los estados sin tareas quedan en 0.
Map<String, int> contarPorEstado(List<Tarea> tareas) {
  final conteo = {for (final estado in estadosTarea) estado: 0};

  for (final tarea in tareas) {
    if (conteo.containsKey(tarea.estado)) {
      conteo[tarea.estado] = conteo[tarea.estado]! + 1;
    }
  }
  return conteo;
}

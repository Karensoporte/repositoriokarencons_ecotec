import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/tarea.dart';
import 'package:monitoring/utils/tareas_por_usuario.dart';

Tarea _tarea(int id, int usuarioId, String estado) {
  return Tarea(
    id: id,
    usuarioId: usuarioId,
    titulo: 'Tarea $id',
    descripcion: 'Descripción $id',
    estado: estado,
  );
}

void main() {
  group('tareasDelUsuario', () {
    test('devuelve solo las tareas del usuario', () {
      final tareas = [
        _tarea(1, 1, 'Pendiente'),
        _tarea(2, 2, 'Pendiente'),
        _tarea(3, 1, 'Completada'),
      ];

      final resultado = tareasDelUsuario(tareas, 1);

      expect(resultado.map((t) => t.id), [1, 3]);
    });

    test('ordena pendientes, en proceso y completadas', () {
      final tareas = [
        _tarea(1, 1, 'Completada'),
        _tarea(2, 1, 'En proceso'),
        _tarea(3, 1, 'Pendiente'),
      ];

      final resultado = tareasDelUsuario(tareas, 1);

      expect(resultado.map((t) => t.estado), [
        'Pendiente',
        'En proceso',
        'Completada',
      ]);
    });

    test('dentro de un estado conserva el orden de la lista', () {
      final tareas = [
        _tarea(5, 1, 'Pendiente'),
        _tarea(2, 1, 'Completada'),
        _tarea(3, 1, 'Pendiente'),
      ];

      final resultado = tareasDelUsuario(tareas, 1);

      expect(resultado.map((t) => t.id), [5, 3, 2]);
    });

    test('un estado desconocido va al final', () {
      final tareas = [_tarea(1, 1, 'Archivada'), _tarea(2, 1, 'Completada')];

      final resultado = tareasDelUsuario(tareas, 1);

      expect(resultado.map((t) => t.id), [2, 1]);
    });

    test('un usuario sin tareas devuelve una lista vacía', () {
      final tareas = [_tarea(1, 2, 'Pendiente')];

      expect(tareasDelUsuario(tareas, 1), isEmpty);
    });

    test('no cambia la lista que recibe', () {
      final tareas = [_tarea(1, 1, 'Completada'), _tarea(2, 1, 'Pendiente')];

      tareasDelUsuario(tareas, 1);

      expect(tareas.map((t) => t.id), [1, 2]);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/tarea.dart';
import 'package:monitoring/utils/filtro_tareas.dart';

Tarea _tarea(
  int id,
  String titulo,
  String estado, {
  String descripcion = 'Sin detalle',
}) {
  return Tarea(
    id: id,
    usuarioId: 1,
    titulo: titulo,
    descripcion: descripcion,
    estado: estado,
  );
}

void main() {
  final tareas = [
    _tarea(1, 'Reunión con el cliente', 'Pendiente'),
    _tarea(2, 'Enviar informe', 'En proceso', descripcion: 'Revisar cifras'),
    _tarea(3, 'Preparar presentación', 'Completada'),
    _tarea(
      4,
      'Comprar material',
      'Pendiente',
      descripcion: 'Papelería y tinta',
    ),
  ];

  List<int> ids(List<Tarea> lista) => lista.map((t) => t.id).toList();

  group('normalizarTexto', () {
    test('pasa a minúsculas, recorta y quita tildes', () {
      expect(normalizarTexto('  Reunión ÁÉÍÓÚ Ü  '), 'reunion aeiou u');
    });
  });

  group('filtrarTareas', () {
    test('sin filtros devuelve todas en el mismo orden', () {
      expect(ids(filtrarTareas(tareas)), [1, 2, 3, 4]);
    });

    test('filtra por estado', () {
      final resultado = filtrarTareas(tareas, estado: 'Pendiente');
      expect(ids(resultado), [1, 4]);
    });

    test('busca sin importar mayúsculas ni tildes', () {
      expect(ids(filtrarTareas(tareas, texto: 'reunion')), [1]);
      expect(ids(filtrarTareas(tareas, texto: 'PRESENTACION')), [3]);
    });

    test('busca también en la descripción', () {
      expect(ids(filtrarTareas(tareas, texto: 'papeleria')), [4]);
    });

    test('combina texto y estado', () {
      final resultado = filtrarTareas(
        tareas,
        texto: 'en',
        estado: 'En proceso',
      );
      expect(ids(resultado), [2]);
    });

    test('sin coincidencias devuelve lista vacía', () {
      expect(filtrarTareas(tareas, texto: 'xyz'), isEmpty);
      expect(
        filtrarTareas(tareas, texto: 'reunion', estado: 'Completada'),
        isEmpty,
      );
    });
  });

  group('contarPorEstado', () {
    test('cuenta cada estado', () {
      expect(contarPorEstado(tareas), {
        'Pendiente': 2,
        'En proceso': 1,
        'Completada': 1,
      });
    });

    test('incluye ceros cuando no hay tareas de un estado', () {
      final soloPendientes = [_tarea(1, 'Una', 'Pendiente')];
      expect(contarPorEstado(soloPendientes), {
        'Pendiente': 1,
        'En proceso': 0,
        'Completada': 0,
      });
      expect(contarPorEstado([]), {
        'Pendiente': 0,
        'En proceso': 0,
        'Completada': 0,
      });
    });
  });
}

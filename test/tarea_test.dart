
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/tarea.dart';

void main() {
  test('Convierte un JSON en una tarea', () {
    final tarea = Tarea.fromJson({
      'id': 1,
      'userId': 2,
      'title': 'Visita al cliente',
      'description': 'Revisar pedido',
      'completed': false,
      'type': 'Visita',
    });

    expect(tarea.id, 1);
    expect(tarea.usuarioId, 2);
    expect(tarea.titulo, 'Visita al cliente');
    expect(tarea.estado, 'Pendiente');
    expect(tarea.tipo, 'Visita');
  });

  test('Convierte una tarea completada desde JSON', () {
    final tarea = Tarea.fromJson({
      'id': 1,
      'userId': 2,
      'title': 'Visita al cliente',
      'completed': true,
    });

    expect(tarea.estado, 'Completada');
  });

  test('Usa valores por defecto si faltan datos en el JSON', () {
    final tarea = Tarea.fromJson({'id': 1});

    expect(tarea.titulo, 'Sin título');
    expect(tarea.tipo, 'General');
  });

  test('Convierte una tarea en JSON', () {
    const tarea = Tarea(
      id: 1,
      usuarioId: 2,
      titulo: 'Revisar inventario',
      descripcion: 'Verificar productos',
      estado: 'En proceso',
      tipo: 'General',
    );

    final json = tarea.toJson();

    expect(json['id'], 1);
    expect(json['userId'], 2);
    expect(json['title'], 'Revisar inventario');
    expect(json['status'], 'En proceso');
  });

  test('Actualiza los datos de una tarea con copyWith', () {
    const tarea = Tarea(
      id: 1,
      usuarioId: 2,
      titulo: 'Tarea inicial',
      descripcion: 'Descripción inicial',
      estado: 'Pendiente',
    );

    final actualizada = tarea.copyWith(
      titulo: 'Tarea actualizada',
      estado: 'Completada',
    );

    expect(actualizada.titulo, 'Tarea actualizada');
    expect(actualizada.estado, 'Completada');
    expect(actualizada.id, 1);
    expect(actualizada.usuarioId, 2);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/tarea.dart';
import 'package:monitoring/models/usuario.dart';
import 'package:monitoring/screens/tareas_usuario_screen.dart';
import 'package:monitoring/screens/usuarios_screen.dart';
import 'package:monitoring/services/almacenamiento_service.dart';
import 'package:monitoring/services/api_service.dart';

const _ana = Usuario(
  id: 1,
  nombre: 'Ana Torres',
  correo: 'ana@monitoring.com',
  nombreUsuario: 'ana',
);

const _luis = Usuario(
  id: 2,
  nombre: 'Luis Vera',
  correo: 'luis@monitoring.com',
  nombreUsuario: 'luis',
);

const _tareas = [
  Tarea(
    id: 1,
    usuarioId: 1,
    titulo: 'Visitar al cliente',
    descripcion: 'Revisar el pedido',
    estado: 'Completada',
  ),
  Tarea(
    id: 2,
    usuarioId: 1,
    titulo: 'Llamar al proveedor',
    descripcion: 'Confirmar la entrega',
    estado: 'Pendiente',
  ),
  Tarea(
    id: 3,
    usuarioId: 3,
    titulo: 'Tarea de otra persona',
    descripcion: 'No debe aparecer',
    estado: 'Pendiente',
  ),
];

class _ApiPrueba extends ApiService {
  const _ApiPrueba();

  @override
  Future<List<Usuario>> obtenerUsuarios() async => [_ana, _luis];

  @override
  Future<List<Tarea>> obtenerTareas() async => _tareas;
}

class _AlmacenamientoPrueba extends AlmacenamientoService {
  const _AlmacenamientoPrueba();

  @override
  Future<List<Tarea>> obtenerTareas() async => _tareas;

  @override
  Future<void> guardarTareas(List<Tarea> tareas) async {}
}

Widget _app(Widget pantalla) => MaterialApp(home: pantalla);

void main() {
  testWidgets('muestra solo las tareas del usuario, pendientes primero', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const TareasUsuarioScreen(
          usuario: _ana,
          apiService: _ApiPrueba(),
          almacenamientoService: _AlmacenamientoPrueba(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ana Torres'), findsOneWidget);
    expect(find.text('Resumen de tareas'), findsOneWidget);
    expect(find.text('Tarea de otra persona'), findsNothing);

    final pendiente = tester.getTopLeft(find.text('Llamar al proveedor'));
    final completada = tester.getTopLeft(find.text('Visitar al cliente'));
    expect(pendiente.dy, lessThan(completada.dy));
  });

  testWidgets('avisa cuando el usuario no tiene tareas', (tester) async {
    await tester.pumpWidget(
      _app(
        const TareasUsuarioScreen(
          usuario: _luis,
          apiService: _ApiPrueba(),
          almacenamientoService: _AlmacenamientoPrueba(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Este usuario no tiene tareas asignadas'), findsOneWidget);
  });

  testWidgets('al tocar un usuario se abren sus tareas', (tester) async {
    await tester.pumpWidget(
      _app(
        const UsuariosScreen(
          apiService: _ApiPrueba(),
          almacenamientoService: _AlmacenamientoPrueba(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ana Torres'));
    await tester.pumpAndSettle();

    expect(find.byType(TareasUsuarioScreen), findsOneWidget);
    expect(find.text('Llamar al proveedor'), findsOneWidget);
  });
}

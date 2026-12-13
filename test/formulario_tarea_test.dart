import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/tarea.dart';
import 'package:monitoring/models/usuario.dart';
import 'package:monitoring/screens/formulario_tarea_screen.dart';
import 'package:monitoring/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiServicePrueba extends ApiService {
  @override
  Future<List<Usuario>> obtenerUsuarios() async {
    return [
      const Usuario(
        id: 1,
        nombre: 'Usuario de prueba',
        correo: 'prueba@monitoring.com',
        nombreUsuario: 'prueba',
      ),
    ];
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> mostrarFormulario(WidgetTester tester, {Tarea? tarea}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: FormularioTareaScreen(
          apiService: ApiServicePrueba(),
          tarea: tarea,
        ),
      ),
    );

    await tester.pumpAndSettle();
  }

  testWidgets('Muestra los textos de creación', (tester) async {
    await mostrarFormulario(tester);

    expect(find.text('Nueva tarea'), findsOneWidget);
    expect(find.text('Estado inicial'), findsOneWidget);
    expect(find.text('Editar tarea'), findsNothing);
  });

  testWidgets('Muestra los textos de edición', (tester) async {
    await mostrarFormulario(
      tester,
      tarea: const Tarea(
        id: 1,
        usuarioId: 1,
        titulo: 'Tarea de prueba',
        descripcion: 'Descripción de prueba',
        estado: 'En proceso',
      ),
    );

    expect(find.text('Editar tarea'), findsOneWidget);
    expect(find.text('Estado'), findsOneWidget);
    expect(find.text('Nueva tarea'), findsNothing);
    expect(find.text('Estado inicial'), findsNothing);
  });
}

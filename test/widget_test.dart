
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoring/models/usuario.dart';
import 'package:monitoring/screens/usuarios_screen.dart';
import 'package:monitoring/services/api_service.dart';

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
  testWidgets('Muestra la lista de usuarios', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: UsuariosScreen(
          apiService: ApiServicePrueba(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Usuarios'), findsOneWidget);
    expect(find.text('Usuario de prueba'), findsOneWidget);
    expect(find.text('prueba@monitoring.com'), findsOneWidget);
    expect(find.text('@prueba'), findsOneWidget);
  });
}

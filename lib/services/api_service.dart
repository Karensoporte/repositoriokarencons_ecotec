
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/usuario.dart';
import '../models/tarea.dart';

class ApiService {
  const ApiService();
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Usuario>> obtenerUsuarios() async {
    final respuesta = await http.get(
      Uri.parse('$baseUrl/users'),
    );

    if (respuesta.statusCode == 200) {
      final List<dynamic> datos = jsonDecode(respuesta.body);

      return datos
          .map((json) => Usuario.fromJson(json))
          .toList();
    }

    throw Exception('No se pudieron cargar los usuarios');
  }

  Future<List<Tarea>> obtenerTareas() async {
    final respuesta = await http.get(
      Uri.parse('$baseUrl/todos'),
    );

    if (respuesta.statusCode == 200) {
      final List<dynamic> datos = jsonDecode(respuesta.body);

      return datos
          .map((json) => Tarea.fromJson(json))
          .toList();
    }

    throw Exception('No se pudieron cargar las tareas');
  }
}

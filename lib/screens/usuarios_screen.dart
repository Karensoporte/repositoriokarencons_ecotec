import 'package:flutter/material.dart';

import '../models/usuario.dart';
import '../services/almacenamiento_service.dart';
import '../services/api_service.dart';
import 'tareas_usuario_screen.dart';

class UsuariosScreen extends StatefulWidget {
  final ApiService apiService;
  final AlmacenamientoService almacenamientoService;

  const UsuariosScreen({
    super.key,
    this.apiService = const ApiService(),
    this.almacenamientoService = const AlmacenamientoService(),
  });

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  late Future<List<Usuario>> _usuariosFuture;
  final TextEditingController _busquedaController = TextEditingController();

  String _busqueda = '';

  @override
  void initState() {
    super.initState();
    _usuariosFuture = widget.apiService.obtenerUsuarios();
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  void _cargarUsuarios() {
    setState(() {
      _usuariosFuture = widget.apiService.obtenerUsuarios();
    });
  }

  void _abrirTareas(Usuario usuario) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TareasUsuarioScreen(
          usuario: usuario,
          apiService: widget.apiService,
          almacenamientoService: widget.almacenamientoService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios'), centerTitle: true),
      body: FutureBuilder<List<Usuario>>(
        future: _usuariosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 55, color: Colors.red),
                  const SizedBox(height: 12),
                  const Text('No se pudieron cargar los usuarios'),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _cargarUsuarios,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final usuarios = snapshot.data ?? [];
          final usuariosFiltrados = usuarios.where((usuario) {
            final busqueda = _busqueda.toLowerCase();

            return usuario.nombre.toLowerCase().contains(busqueda) ||
                usuario.correo.toLowerCase().contains(busqueda) ||
                usuario.nombreUsuario.toLowerCase().contains(busqueda);
          }).toList();

          if (usuarios.isEmpty) {
            return const Center(child: Text('No hay usuarios disponibles'));
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _busquedaController,
                  decoration: InputDecoration(
                    hintText: 'Buscar usuario...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _busquedaController.clear();
                        setState(() {
                          _busqueda = '';
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (valor) {
                    setState(() {
                      _busqueda = valor;
                    });
                  },
                ),
              ),
              Expanded(
                child: usuariosFiltrados.isEmpty
                    ? const Center(child: Text('No se encontraron usuarios'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: usuariosFiltrados.length,
                        itemBuilder: (context, index) {
                          final usuario = usuariosFiltrados[index];

                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(
                                  usuario.nombre.isNotEmpty
                                      ? usuario.nombre[0].toUpperCase()
                                      : '?',
                                ),
                              ),
                              title: Text(usuario.nombre),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(usuario.correo),
                                  Text('@${usuario.nombreUsuario}'),
                                ],
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => _abrirTareas(usuario),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

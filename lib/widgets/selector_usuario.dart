
import 'package:flutter/material.dart';
import '../models/usuario.dart';

class SelectorUsuario extends StatelessWidget {
  final List<Usuario> usuarios;
  final int? usuarioSeleccionado;
  final ValueChanged<int?> onChanged;

  const SelectorUsuario({
    super.key,
    required this.usuarios,
    required this.usuarioSeleccionado,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: usuarioSeleccionado,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Usuario responsable',
        border: OutlineInputBorder(),
      ),
      items: usuarios.map((usuario) {
        return DropdownMenuItem<int>(
          value: usuario.id,
          child: Text(usuario.nombre),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (valor) =>
          valor == null ? 'Selecciona un usuario.' : null,
    );
  }
}

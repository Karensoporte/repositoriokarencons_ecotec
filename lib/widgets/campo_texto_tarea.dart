
import 'package:flutter/material.dart';

class CampoTextoTarea extends StatelessWidget {
  final TextEditingController controller;
  final String etiqueta;
  final int maxLineas;
  final int longitudMinima;

  const CampoTextoTarea({
    super.key,
    required this.controller,
    required this.etiqueta,
    this.maxLineas = 1,
    this.longitudMinima = 3,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLineas,
      decoration: InputDecoration(
        labelText: etiqueta,
        border: const OutlineInputBorder(),
        alignLabelWithHint: maxLineas > 1,
      ),
      validator: (valor) {
        if (valor == null || valor.trim().isEmpty) {
          return 'Ingresa $etiqueta.';
        }

        if (valor.trim().length < longitudMinima) {
          return 'Debe tener al menos $longitudMinima caracteres.';
        }

        return null;
      },
    );
  }
}

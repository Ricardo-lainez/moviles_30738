import 'package:flutter/material.dart';

class SelectorAtom extends StatelessWidget {
  final String valorActual;
  final List<String> opciones;
  final String etiqueta;
  final Function(String?) alCambiar;

  const SelectorAtom({
    super.key,
    required this.valorActual,
    required this.opciones,
    required this.etiqueta,
    required this.alCambiar,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valorActual,
      decoration: InputDecoration(
        labelText: etiqueta,
      ),
      items: opciones.map((String opcion) {
        return DropdownMenuItem<String>(
          value: opcion,
          child: Text(opcion),
        );
      }).toList(),
      onChanged: alCambiar,
    );
  }
}

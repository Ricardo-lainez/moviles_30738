import 'package:flutter/material.dart';

class CampoTextoAtom extends StatelessWidget {
  final TextEditingController controlador;
  final String etiqueta;
  final String? Function(String?)? validador;
  final TextInputType tipoTeclado;

  const CampoTextoAtom({
    super.key,
    required this.controlador,
    required this.etiqueta,
    this.validador,
    this.tipoTeclado = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controlador,
      decoration: InputDecoration(
        labelText: etiqueta,
      ),
      keyboardType: tipoTeclado,
      validator: validador,
    );
  }
}

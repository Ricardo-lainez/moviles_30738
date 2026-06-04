import 'package:flutter/material.dart';

class TextoEtiquetaAtom extends StatelessWidget {
  final String texto;
  final bool esTitulo;
  final bool esNegrita;

  const TextoEtiquetaAtom({
    super.key,
    required this.texto,
    this.esTitulo = false,
    this.esNegrita = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontSize: esTitulo ? 18 : 16,
        fontWeight: (esTitulo || esNegrita) ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}

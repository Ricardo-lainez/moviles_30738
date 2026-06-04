import 'package:flutter/material.dart';

class BotonPrincipalAtom extends StatelessWidget {
  final String texto;
  final VoidCallback alPresionar;

  const BotonPrincipalAtom({
    super.key,
    required this.texto,
    required this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: alPresionar,
      child: Text(texto),
    );
  }
}

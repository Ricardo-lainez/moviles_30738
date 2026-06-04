import 'package:flutter/material.dart';
import '../atomos/campo_texto_atom.dart';
import '../atomos/selector_atom.dart';
import '../atomos/boton_principal_atom.dart';

class FormularioPedidoMolecula extends StatelessWidget {
  final TextEditingController nombreController;
  final TextEditingController bolasController;
  final String presentacionActual;
  final String toppingActual;
  final List<String> opcionesPresentacion;
  final List<String> opcionesTopping;
  final Function(String?) alCambiarPresentacion;
  final Function(String?) alCambiarTopping;
  final String? Function(String?)? validarNombre;
  final String? Function(String?)? validarBolas;
  final VoidCallback alEnviar;

  const FormularioPedidoMolecula({
    super.key,
    required this.nombreController,
    required this.bolasController,
    required this.presentacionActual,
    required this.toppingActual,
    required this.opcionesPresentacion,
    required this.opcionesTopping,
    required this.alCambiarPresentacion,
    required this.alCambiarTopping,
    required this.alEnviar,
    this.validarNombre,
    this.validarBolas,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CampoTextoAtom(
          controlador: nombreController,
          etiqueta: 'Nombre del Cliente',
          validador: validarNombre,
        ),
        const SizedBox(height: 15),
        SelectorAtom(
          valorActual: presentacionActual,
          opciones: opcionesPresentacion,
          etiqueta: 'Presentación',
          alCambiar: alCambiarPresentacion,
        ),
        const SizedBox(height: 15),
        CampoTextoAtom(
          controlador: bolasController,
          etiqueta: 'Número de Bolas',
          tipoTeclado: TextInputType.number,
          validador: validarBolas,
        ),
        const SizedBox(height: 15),
        SelectorAtom(
          valorActual: toppingActual,
          opciones: opcionesTopping,
          etiqueta: 'Topping',
          alCambiar: alCambiarTopping,
        ),
        const SizedBox(height: 30),
        BotonPrincipalAtom(
          texto: 'Generar Nota de Venta',
          alPresionar: alEnviar,
        ),
      ],
    );
  }
}

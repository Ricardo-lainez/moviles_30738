import 'package:flutter/material.dart';
import '../../modelo/pedido_helado_modelo.dart';
import '../atomos/texto_etiqueta_atom.dart';

class ResumenNotaVentaMolecula extends StatelessWidget {
  final PedidoHeladoModelo pedido;

  const ResumenNotaVentaMolecula({
    super.key,
    required this.pedido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: TextoEtiquetaAtom(
                texto: 'NOTA DE VENTA',
                esTitulo: true,
              ),
            ),
            const Divider(height: 30),
            _crearFila('Cliente:', pedido.nombreCliente),
            _crearFila('Presentación:', pedido.presentacion),
            _crearFila('Número de Bolas:', pedido.numeroBolas.toString()),
            _crearFila('Topping:', pedido.topping),
            const Divider(height: 30),
            _crearFila('Subtotal:', '\$${pedido.subtotal.toStringAsFixed(2)}'),
            _crearFila('IVA (15%):', '\$${pedido.iva.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            _crearFila('TOTAL A PAGAR:', '\$${pedido.total.toStringAsFixed(2)}', esNegrita: true),
          ],
        ),
      ),
    );
  }

  Widget _crearFila(String etiqueta, String valor, {bool esNegrita = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextoEtiquetaAtom(texto: etiqueta, esNegrita: esNegrita),
          TextoEtiquetaAtom(texto: valor, esNegrita: esNegrita),
        ],
      ),
    );
  }
}

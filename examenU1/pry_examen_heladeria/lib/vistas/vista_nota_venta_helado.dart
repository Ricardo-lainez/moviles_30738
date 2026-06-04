import 'package:flutter/material.dart';
import '../modelo/pedido_helado_modelo.dart';
import '../widgets/moleculas/resumen_nota_venta_molecula.dart';

class VistaNotaVentaHelado extends StatelessWidget {
  const VistaNotaVentaHelado({super.key});

  @override
  Widget build(BuildContext context) {
    final pedido = ModalRoute.of(context)!.settings.arguments as PedidoHeladoModelo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumen del Pedido'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ResumenNotaVentaMolecula(pedido: pedido),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}

import '../modelo/pedido_helado_modelo.dart';

class HeladoControlador {
  final double precioCono = 1.0;
  final double precioVaso = 1.5;
  final double precioTarrina = 2.0;
  final double precioBola = 0.5;
  final double precioTopping = 0.25;
  final double ivaPorcentaje = 0.15;

  String? validarNombre(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'El nombre del cliente es obligatorio';
    }
    // Expresión regular para permitir solo letras y espacios (incluyendo tildes y ñ)
    final regExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
    if (!regExp.hasMatch(valor)) {
      return 'El nombre solo debe contener letras';
    }
    return null;
  }

  String? validarNumeroBolas(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'El número de bolas es obligatorio';
    }
    final numero = int.tryParse(valor);
    if (numero == null) {
      return 'Debe ingresar un número válido';
    }
    if (numero <= 0) {
      return 'El número de bolas debe ser mayor a cero';
    }
    if (numero > 20) {
      return 'El máximo de bolas permitido es 20';
    }
    return null;
  }

  PedidoHeladoModelo calcularPedido({
    required String nombre,
    required String presentacion,
    required int numeroBolas,
    required String topping,
  }) {
    double precioBase = 0.0;
    if (presentacion == 'Cono') precioBase = precioCono;
    if (presentacion == 'Vaso') precioBase = precioVaso;
    if (presentacion == 'Tarrina') precioBase = precioTarrina;

    double valorBolas = numeroBolas * precioBola;
    double valorTopping = (topping != 'Ninguno' && topping.isNotEmpty) ? precioTopping : 0.0;

    double subtotal = precioBase + valorBolas + valorTopping;
    double iva = subtotal * ivaPorcentaje;
    double total = subtotal + iva;

    return PedidoHeladoModelo(
      nombreCliente: nombre,
      presentacion: presentacion,
      numeroBolas: numeroBolas,
      topping: topping,
      subtotal: subtotal,
      iva: iva,
      total: total,
    );
  }
}

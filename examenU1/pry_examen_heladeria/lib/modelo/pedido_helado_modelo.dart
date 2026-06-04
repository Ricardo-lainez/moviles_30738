class PedidoHeladoModelo {
  String nombreCliente;
  String presentacion;
  int numeroBolas;
  String topping;
  double subtotal;
  double iva;
  double total;

  PedidoHeladoModelo({
    this.nombreCliente = '',
    this.presentacion = '',
    this.numeroBolas = 0,
    this.topping = '',
    this.subtotal = 0.0,
    this.iva = 0.0,
    this.total = 0.0,
  });
}

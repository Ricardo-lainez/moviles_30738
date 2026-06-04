import 'package:flutter/material.dart';
import '../vistas/vista_heladeria.dart';
import '../vistas/vista_nota_venta_helado.dart';

class AppRutas {
  static const String heladeria = '/heladeria';
  static const String notaVentaHelado = '/notaVentaHelado';

  static Map<String, WidgetBuilder> obtenerRutas() {
    return {
      heladeria: (context) => const VistaHeladeria(),
      notaVentaHelado: (context) => const VistaNotaVentaHelado(),
    };
  }
}

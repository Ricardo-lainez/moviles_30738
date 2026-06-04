import 'package:flutter/material.dart';
import '../controlador/helado_controlador.dart';
import '../widgets/moleculas/formulario_pedido_molecula.dart';

class VistaHeladeria extends StatefulWidget {
  const VistaHeladeria({super.key});

  @override
  State<VistaHeladeria> createState() => _VistaHeladeriaState();
}

class _VistaHeladeriaState extends State<VistaHeladeria> {
  final _formKey = GlobalKey<FormState>();
  final _controladorHelado = HeladoControlador();
  
  final _nombreController = TextEditingController();
  final _bolasController = TextEditingController();
  
  String _presentacionSeleccionada = 'Cono';
  String _toppingSeleccionado = 'Ninguno';

  final List<String> _opcionesPresentacion = ['Cono', 'Vaso', 'Tarrina'];
  final List<String> _opcionesTopping = ['Ninguno', 'Chocolate', 'Chispas'];

  void _enviarFormulario() {
    if (_formKey.currentState!.validate()) {
      final pedido = _controladorHelado.calcularPedido(
        nombre: _nombreController.text,
        presentacion: _presentacionSeleccionada,
        numeroBolas: int.parse(_bolasController.text),
        topping: _toppingSeleccionado,
      );

      Navigator.pushNamed(
        context,
        '/notaVentaHelado',
        arguments: pedido,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Heladería'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: FormularioPedidoMolecula(
            nombreController: _nombreController,
            bolasController: _bolasController,
            presentacionActual: _presentacionSeleccionada,
            toppingActual: _toppingSeleccionado,
            opcionesPresentacion: _opcionesPresentacion,
            opcionesTopping: _opcionesTopping,
            alCambiarPresentacion: (valor) {
              setState(() => _presentacionSeleccionada = valor!);
            },
            alCambiarTopping: (valor) {
              setState(() => _toppingSeleccionado = valor!);
            },
            validarNombre: _controladorHelado.validarNombre,
            validarBolas: _controladorHelado.validarNumeroBolas,
            alEnviar: _enviarFormulario,
          ),
        ),
      ),
    );
  }
}

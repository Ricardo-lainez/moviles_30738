import 'package:flutter/material.dart';
import '../controller/primo_controller.dart';

// Atomos
class LabelText extends StatelessWidget {
  final String texto;

  LabelText(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      textAlign: TextAlign.center,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    );
  }
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  NumberField({super.key, required this.controller, this.hintText = 'Ingrese un número'});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: hintText,
      ),
    );
  }
}

class Button extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  Button({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }
}

// Etiqueta de resultado
class ResultadoEtiqueta extends StatelessWidget {
  final String texto;
  ResultadoEtiqueta({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      textAlign: TextAlign.center,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    );
  }
}

// Molécula
class DosNumerosInput extends StatelessWidget {
  final TextEditingController controller1;
  final TextEditingController controller2;

  DosNumerosInput({super.key, required this.controller1, required this.controller2});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        LabelText('Número 1: '),
        SizedBox(height: 5),
        NumberField(controller: controller1, hintText: 'Primer número'),
        SizedBox(height: 15),
        LabelText('Número 2: '),
        SizedBox(height: 5),
        NumberField(controller: controller2, hintText: 'Segundo número'),
      ],
    );
  }
}

// Organismo
class PrimoCard extends StatefulWidget {
  @override
  State<PrimoCard> createState() => PrimoCardState();
}

class PrimoCardState extends State<PrimoCard> {
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();

  // Instanciar
  final PrimoController primoController = PrimoController();
  String resultado = ' ';

  void verificarPrimos() {
    setState(() {
      resultado = primoController.verificar(controller1.text, controller2.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            DosNumerosInput(controller1: controller1, controller2: controller2),
            SizedBox(height: 20),
            Button(onPressed: verificarPrimos, text: 'Verificar Primos Relativos'),
            SizedBox(height: 20),
            ResultadoEtiqueta(texto: resultado),
          ],
        ),
      ),
    );
  }
}

// Página
class PrimoPagina extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Primos Relativos'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: PrimoCard(),
        ),
      ),
    );
  }
}

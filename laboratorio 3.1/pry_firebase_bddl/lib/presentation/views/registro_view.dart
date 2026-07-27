import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/chat_provider.dart';
import '../providers/usuario_provider.dart';

class RegistroView extends ConsumerWidget {
  RegistroView({super.key});

  final TextEditingController controller = TextEditingController();

  Future<void> _continuar(BuildContext context, WidgetRef ref) async {
    final nombre = controller.text.trim();
    if (nombre.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nombreUsuario', nombre);

    await ref.read(notificacionesServiceProvider).registrarToken(nombre);

    ref.read(usuarioProvider.notifier).state = nombre;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenido')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¿Cómo te llamas?',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Tu nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _continuar(context, ref),
              child: const Text('Continuar'),
            ),
          ],
        ),
      ),
    );
  }
}

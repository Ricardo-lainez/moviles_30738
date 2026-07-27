import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';
import 'data/services/notificaciones_service.dart';
import 'presentation/providers/usuario_provider.dart';
import 'presentation/views/chat_view.dart';
import 'presentation/views/registro_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseAuth.instance.signInAnonymously();

  final prefs = await SharedPreferences.getInstance();
  final nombreGuardado = prefs.getString('nombreUsuario');

  if (nombreGuardado != null) {
    await NotificacionesService().registrarToken(nombreGuardado);
  }

  runApp(
    ProviderScope(
      overrides: [
        usuarioProvider.overrideWith((ref) => nombreGuardado),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(usuarioProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: usuario == null ? RegistroView() : ChatView(),
    );
  }
}
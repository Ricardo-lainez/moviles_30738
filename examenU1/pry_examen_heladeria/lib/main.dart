import 'package:flutter/material.dart';
import 'themes/app_theme.dart';
import 'rutas/app_rutas.dart';

void main() {
  runApp(const MiAppHeladeria());
}

class MiAppHeladeria extends StatelessWidget {
  const MiAppHeladeria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Heladería MVC',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRutas.heladeria,
      routes: AppRutas.obtenerRutas(),
    );
  }
}

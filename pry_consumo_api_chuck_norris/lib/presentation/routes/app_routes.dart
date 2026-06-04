import 'package:flutter/material.dart';
import '../views/home_page.dart';
import '../views/detalle_page.dart';
import '../views/joke_grid_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (context) => HomePage(),
    "/detalle": (context) => DetallePage(),
    "/chuck": (context) => const JokeGridPage(),
  };

}

import 'package:flutter/material.dart';
import 'package:programacion_funcional/pokemons/presentation/screens/poke_screen.dart';

import 'core/di/injection_container.dart';

void main() async {
  initInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PokeScreen()
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/temas_provider.dart';
import 'screens/perfil_screen.dart';
import 'theme/app_tema.dart';

void main() {
  runApp(
    // El Provider va arriba de MaterialApp para que lo vean todas las pantallas.
    ChangeNotifierProvider(
      create: (_) => TemasProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: crearTema(),
      home: const PerfilScreen(),
    );
  }
}
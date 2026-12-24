import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/formulario_tema_provider.dart';
import 'providers/temas_provider.dart';
import 'screens/perfil_screen.dart';
import 'theme/app_tema.dart';
import 'providers/sugeridos_provider.dart';
import 'repositories/temas_sugeridos_repository.dart';
import 'services/trivia_service.dart';
import 'providers/configuracion_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TemasProvider()),
        ChangeNotifierProvider(create: (_) => FormularioTemaProvider()),
        ChangeNotifierProvider(create: (_) => ConfiguracionProvider()),
        ChangeNotifierProxyProvider<TemasProvider, SugeridosProvider>(
          create: (_) => SugeridosProvider(
            TemasSugeridosRepository(TriviaService()),
          ),
          update: (_, temas, sugeridos) => sugeridos!..conectar(temas),
        ),
      ],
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
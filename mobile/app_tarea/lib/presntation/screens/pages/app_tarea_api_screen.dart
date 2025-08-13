import 'package:app_tarea/config/theme/app_theme.dart';
import 'package:app_tarea/presntation/screens/pages/mostrar_tareas_screen.dart';
import 'package:flutter/material.dart';

class AppTareaApiScreen extends StatelessWidget {
  const AppTareaApiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 5).theme(),
      initialRoute: '/',
      routes: {'/': (context) => MostrarTareasScreen()},
    );
  }
}

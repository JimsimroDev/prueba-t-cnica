import 'package:app_tarea/presntation/screens/pages/app_tarea_api_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const TareaApp());

class TareaApp extends StatelessWidget {
  const TareaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const AppTareaApiScreen();
  }
}

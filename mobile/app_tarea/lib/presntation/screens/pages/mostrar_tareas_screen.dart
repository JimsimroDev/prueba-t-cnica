

import 'package:app_tarea/domain/entities/tarea.dart';
import 'package:app_tarea/presntation/screens/pages/crear_tareas.dart';
import 'package:app_tarea/presntation/screens/widgets/tarea_card.dart';
import 'package:app_tarea/service/api_service.dart';
import 'package:flutter/material.dart';

class  MostrarTareasScreen extends StatefulWidget {
  const MostrarTareasScreen({super.key});

  @override
  State<MostrarTareasScreen> createState() => _MostrarTareasScreen();
}

class _MostrarTareasScreen extends State<MostrarTareasScreen> {
  final TareaService _tareaService = TareaService();

  Future<List<Map<String, dynamic>>> _obtenerTareas() {
    return _tareaService.obtenerTareas().then((productos) =>
        productos.map((tarea) => tarea as Map<String, dynamic>).toList());
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        color: colors.secondaryContainer,
        child: Column(
          children: [
            const SizedBox(height: 25),
            _header(colors),
            Expanded(child: _buildBody(colors)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CrearTarea()),
          );
          setState(() {}); // Refrescar la pantalla
        },
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _header(ColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Lista de Tareas',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
       
        ],
      ),
    );
  }

  Widget _buildBody(ColorScheme colors) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _obtenerTareas(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final tareas = snapshot.data;

        if (tareas == null || tareas.isEmpty) {
          return const Center(child: Text('No hay tareas disponibles'));
        }

        return ListView.builder(
          itemCount: (tareas.length / 2).ceil(),
          itemBuilder: (context, index) {
            final int primerIndex = index * 2;
            final int segundoIndex = primerIndex + 1;

            return Row(
              children: [
                Expanded(
                  child: TareaCard(
                    colors: colors,
                    tarea: Tarea.fromMap(tareas[primerIndex]),
                    onRefresh: _refreshList,
                  ),
                ),
                if (segundoIndex < tareas.length)
                  Expanded(
                    child: TareaCard(
                      colors: colors,
                      tarea: Tarea.fromMap(tareas[segundoIndex]),
                      onRefresh: _refreshList,
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  void _refreshList() {
    setState(() {});
  }
}
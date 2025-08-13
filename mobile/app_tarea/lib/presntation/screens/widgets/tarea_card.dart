import 'dart:ui';

import 'package:app_tarea/domain/entities/tarea.dart';
import 'package:app_tarea/presntation/screens/pages/editar_tarea.dart';
import 'package:app_tarea/service/api_service.dart';
import 'package:flutter/material.dart';

class TareaCard extends StatelessWidget {
  final ColorScheme colors;
  final Tarea tarea;
  final VoidCallback onRefresh;

  const TareaCard({
    super.key,
    required this.colors,
    required this.tarea,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    TareaService tareaService = TareaService();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Dismissible(
        key: Key(tarea.id.toString()),
        direction: DismissDirection.endToStart,
        onDismissed: (_) async {
          await tareaService.eliminarTareas(tarea.id ?? 0);

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Tarea eliminada')));

          onRefresh() {
            // Refrescar la pantalla después de eliminar
          }
        },
        background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        child: _buildCard(context),
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.primary, width: 2),
      ),
      child: Column(
        children: [
          Text(
            tarea.titulo,
            style: TextStyle(fontSize: 20, color: colors.primary),
          ),
          const SizedBox(height: 2),
          ClipRRect(borderRadius: BorderRadius.circular(20)),
          const SizedBox(height: 10),

          Text('Descripcion: ${tarea.descripcion}'),
          Text(
            'Estado: ${(tarea.estado ?? false) ? "Pendiente" : "Completada"}',
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: Icon(
                  Icons.remove_red_eye_outlined,
                  color: colors.primary,
                ),
                onPressed: () => _mostrarDetalles(context),
              ),
              IconButton(
                icon: Icon(
                  Icons.drive_file_rename_outline_outlined,
                  color: colors.primary,
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditTarea(tarea: tarea),
                    ),
                  );
                  onRefresh(); // Refrescar la pantalla después de editar
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _mostrarDetalles(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            tarea.titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors.primary,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(borderRadius: BorderRadius.circular(20)),
                const SizedBox(height: 10),
                Text('Titulo: ${tarea.titulo}'),
                Text('Descripcion: ${tarea.descripcion}'),
                Text(
                  'Estado: ${(tarea.estado ?? false) ? "Pendiente" : "Completada"}',
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    int nuevoEstado = (tarea.estado ?? false) ? 0 : 1;
                    await TareaService().cambiarEstadoTarea(
                      tarea.id ?? 0,
                      nuevoEstado,
                    );
                    onRefresh(); // Refrescar la pantalla después de cambiar el estado
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Estado de la tarea actualizado')),
                    );
                  },
                  child: const Text(
                    "Cambiar estado",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary, // Color del botón
                    foregroundColor: Colors.white, // Color del texto
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}

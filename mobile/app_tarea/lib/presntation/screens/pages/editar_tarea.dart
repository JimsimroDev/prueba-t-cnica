import 'package:app_tarea/domain/entities/tarea.dart';
import 'package:app_tarea/service/api_service.dart';
import 'package:flutter/material.dart';

class EditTarea extends StatefulWidget {
  final Tarea tarea;

  const EditTarea({super.key, required this.tarea});

  @override
  State<EditTarea> createState() => _EditTareaState();
}

class _EditTareaState extends State<EditTarea> {
  final _tareaService = TareaService();

  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tituloController;
  late TextEditingController _descripcionController;

  @override
  void initState() {
    super.initState();
    final tarea = widget.tarea;

    _tituloController = TextEditingController(text: tarea.titulo);
    _descripcionController = TextEditingController(text: tarea.descripcion);
  }

  Future<void> _actualizarTarea(Tarea tarea) async {
    await _tareaService.actualizarTareas(tarea);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final outlineInputBorder = UnderlineInputBorder(
      borderSide: BorderSide(color: colors.primary),
      borderRadius: BorderRadius.circular(10),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.secondaryContainer,
        title: const Text('EDITAR TAREA', style: TextStyle(fontSize: 20)),
      ),
      body: _cuerpo(colors, outlineInputBorder),
      backgroundColor: colors.secondaryContainer,
    );
  }

  Padding _cuerpo(ColorScheme colors, UnderlineInputBorder outlineInputBorder) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _nombreProducto(colors, outlineInputBorder),
              const SizedBox(height: 20),
              _descripcionProducto(colors, outlineInputBorder),
              const SizedBox(height: 20),

              const SizedBox(height: 20),
              _botones(),
            ],
          ),
        ),
      ),
    );
  }

  // --- Todos los widgets de formulario (igual que en el form de crear produtos, solo usan los controladores) ---

  TextFormField _nombreProducto(
    ColorScheme colors,
    UnderlineInputBorder outlineInputBorder,
  ) => TextFormField(
    controller: _tituloController,
    decoration: _decorar('Titulo: ', colors, outlineInputBorder),
    validator: _validarCampo,
  );

  TextFormField _descripcionProducto(
    ColorScheme colors,
    UnderlineInputBorder outlineInputBorder,
  ) => TextFormField(
    controller: _descripcionController,
    decoration: _decorar('Descripción de la tarea', colors, outlineInputBorder),
    validator: _validarCampo,
  );

  Row _botones() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: _guardarCambios,
          child: const Text('Actualizar'),
        ),

        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
      ],
    );
  }

  void _guardarCambios() async {
    if (_formKey.currentState?.validate() ?? false) {
      final tareaActualizada = Tarea(
        id: widget.tarea.id, // Ojo aquí, se respeta el mismo ID
        titulo: _tituloController.text,
        descripcion: _descripcionController.text,
      );

      await _actualizarTarea(tareaActualizada);
      Navigator.pop(context);
    }
  }

  InputDecoration _decorar(
    String label,
    ColorScheme colors,
    UnderlineInputBorder border,
  ) {
    return InputDecoration(
      border: InputBorder.none,
      fillColor: colors.primaryContainer,
      enabledBorder: border,
      focusedBorder: border,
      filled: true,
      labelText: label,
    );
  }

  String? _validarCampo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }
}

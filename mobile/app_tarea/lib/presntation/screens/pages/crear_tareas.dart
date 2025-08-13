import 'package:app_tarea/domain/entities/tarea.dart';
import 'package:app_tarea/service/api_service.dart';
import 'package:flutter/material.dart';

class CrearTarea extends StatefulWidget {
  const CrearTarea({super.key});

  @override
  State<CrearTarea> createState() => _CrearTareaState();
}

class _CrearTareaState extends State<CrearTarea> {
  final _tareaService = TareaService();

  Future<void> _agregarTarea(Tarea tarea) async {
    await _tareaService.agregarTareas(tarea.toMap());
  }

  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();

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
        title: Text('AGREGAR TAREA', style: TextStyle(fontSize: 20)),
      ),
      body: _cuerpo(colors, outlineInputBorder),
      backgroundColor: colors.secondaryContainer,
    );
  }

  Padding _cuerpo(ColorScheme colors, UnderlineInputBorder outlineInputBorder) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              _titulo(colors, outlineInputBorder),
              SizedBox(height: 20),
              _descripcionProducto(colors, outlineInputBorder),
              SizedBox(height: 20),

              _botones(),
            ],
          ),
        ),
      ),
    );
  }

  TextFormField _titulo(
    ColorScheme colors,
    UnderlineInputBorder outlineInputBorder,
  ) {
    return TextFormField(
      controller: _tituloController,
      decoration: InputDecoration(
        border: InputBorder.none,
        fillColor: colors.primaryContainer,
        enabledBorder: outlineInputBorder,
        focusedBorder: outlineInputBorder,
        filled: true,
        labelText: 'Nombre de la tarea',
      ),
      validator: _validarCampo,
    );
  }

  TextFormField _descripcionProducto(
    ColorScheme colors,
    UnderlineInputBorder outlineInputBorder,
  ) {
    return TextFormField(
      controller: _descripcionController,
      decoration: InputDecoration(
        border: InputBorder.none,
        fillColor: colors.primaryContainer,
        enabledBorder: outlineInputBorder,
        focusedBorder: outlineInputBorder,
        filled: true,
        labelText: 'Descripción de la tarea',
      ),
      validator: _validarCampo,
    );
  }

  Row _botones() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(onPressed: _guardarTarea, child: const Text('Guardar')),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Regresar'),
        ),
      ],
    );
  }

  void _guardarTarea() async {
    if (_formKey.currentState?.validate() ?? false) {
      final nuevaTarea = Tarea(
        titulo: _tituloController.text,
        descripcion: _descripcionController.text,
      );

      try {
        print(nuevaTarea);
        await _agregarTarea(nuevaTarea);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tarea agregada exitosamente 👌')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error al agregar la tarea: $e 🚨')),
          );
        }
      }
    }
  }
}

String? _validarCampo(value) {
  if (value == null || value.isEmpty) {
    return 'Este campo es obligatorio';
  }
  return null;
}

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app_tarea/domain/entities/tarea.dart';
import 'package:http/http.dart' as http;

class TareaService {
  static const String baseUrl = 'http://10.0.2.2:3000';
  //  static const String baseUrl = 'https://a2d2-45-167-248-7.ngrok-free.app'; // Cambia esto a una URL de ngrok si es necesario

  Future<List<dynamic>> obtenerTareas() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/tareas'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
          .timeout(
            const Duration(seconds: 30), // Aumentamos el timeout a 30 segundos
            onTimeout: () {
              throw TimeoutException('La solicitud tardó demasiado');
            },
          );

      if (response.statusCode == 200) {
        final List<dynamic> decodedData = json.decode(response.body);
        print(decodedData.toString());
        print('Datos obtenidos correctamente. Cantidad: ${decodedData.length}');
        return decodedData;
      } else {
        throw HttpException(
          'Error al cargar tarea. Status: ${response.statusCode}',
        );
      }
    } on SocketException catch (e) {
      throw SocketException(
        'Error de conexión: $e. Verifica tu conexión a Internet.',
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> agregarTareas(Map<String, dynamic> tarea) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tareas'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(tarea),
    );
  }

  Future<void> actualizarTareas(Tarea tarea) async {
    try {
      final response = await http
          .put(
            Uri.parse('$baseUrl/tareas/${tarea.id}'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(tarea.toMap()),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('La operación tardó demasiado tiempo');
            },
          );

      if (response.statusCode != 200) {
        throw Exception(
          'Error al actualizar el tarea: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error al actualizar el tarea: $e');
    }
  }

  Future<void> cambiarEstadoTarea(int id, int nuevoEstado) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/tareas/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'estado': nuevoEstado}),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Error al cambiar el estado de la tarea: ${response.statusCode}',
      );
    }
  }

  Future<void> eliminarTareas(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/tareas/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
    } else {
      throw Exception('Error al eliminar el tarea: ${response.statusCode}');
    }
  }
}

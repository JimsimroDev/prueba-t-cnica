class Tarea {
  final int? id;
  final String titulo;
  final String descripcion;
  final bool? estado;

  const Tarea({
     this.id,
    required this.titulo,
    required this.descripcion,
     this.estado,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'titulo': titulo,
    'descripcion': descripcion,
    'estado': estado,
  };

  factory Tarea.fromMap(Map<String, dynamic> map) {
    return Tarea(
      id: map['id'] as int,
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      estado: map['estado'] is bool
          ? map['estado'] as bool
          : (map['estado'] == 1 || map['estado'] == "true"),
    );
  }

  copyWith({required String nombre, required String descripcion}) {}
}

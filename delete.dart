import 'dart:io';
import 'read.dart';

// 4. ELIMINAR LIBRO
void eliminarLibro(List<Map<String, dynamic>> biblioteca) {
  print('');
  print('--- Eliminar Libro ---');

  if (biblioteca.isEmpty) {
    print('No hay libros registrados para eliminar.');
    return;
  }

  listarLibros(biblioteca);

  // ID del libro a eliminar
  int? id;
  while (id == null || id < 1 || id > biblioteca.length) {
    stdout.write('Ingrese el ID del libro a eliminar: ');
    id = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (id == null || id < 1 || id > biblioteca.length) {
      print('⚠ ID no válido o fuera de rango. Intente de nuevo.');
    }
  }

  int indice = id - 1;
  String titulo = biblioteca[indice]['titulo'];

  biblioteca.removeAt(indice);

  print('');
  print('✔ El libro "$titulo" ha sido eliminado exitosamente.');
}
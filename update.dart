import 'dart:io';
import 'read.dart';

// 3. ACTUALIZAR LIBRO
void actualizarLibro(List<Map<String, dynamic>> biblioteca) {
  print('');
  print('--- Actualizar Libro ---');

  if (biblioteca.isEmpty) {
    print('No hay libros registrados para actualizar.');
    return;
  }

  listarLibros(biblioteca);

  // ID del libro a actualizar
  int? id;
  while (id == null || id < 1 || id > biblioteca.length) {
    stdout.write('Ingrese el ID del libro a actualizar: ');
    id = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (id == null || id < 1 || id > biblioteca.length) {
      print('⚠ ID no válido o fuera de rango. Intente de nuevo.');
    }
  }

  int indice = id - 1;
  print('');
  print('Ingrese los nuevos datos para: "${biblioteca[indice]['titulo']}"');

  // Nuevo título
  String titulo = '';
  while (titulo.isEmpty) {
    stdout.write('Nuevo título: ');
    titulo = stdin.readLineSync()?.trim() ?? '';
    if (titulo.isEmpty) print('⚠ El título no puede estar vacío. Intente de nuevo.');
  }

  // Nuevo autor
  String autor = '';
  while (autor.isEmpty) {
    stdout.write('Nuevo autor: ');
    autor = stdin.readLineSync()?.trim() ?? '';
    if (autor.isEmpty) print('⚠ El autor no puede estar vacío. Intente de nuevo.');
  }

  // Nuevo año
  int? anio;
  while (anio == null || anio < 0) {
    stdout.write('Nuevo año de publicación: ');
    anio = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (anio == null || anio < 0) print('⚠ El año debe ser un número válido. Intente de nuevo.');
  }

  biblioteca[indice] = {
    'titulo': titulo,
    'autor': autor,
    'anio': anio,
  };

  print('');
  print('✔ Libro con ID $id actualizado exitosamente.');
}
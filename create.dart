import 'dart:io';

// 1. AGREGAR LIBRO
void agregarLibro(List<Map<String, dynamic>> biblioteca) {
  print('');
  print('--- Agregar Nuevo Libro ---');

  // Título
  String titulo = '';
  while (titulo.isEmpty) {
    stdout.write('Título: ');
    titulo = stdin.readLineSync()?.trim() ?? '';
    if (titulo.isEmpty) print('⚠ El título no puede estar vacío. Intente de nuevo.');
  }

  // Autor
  String autor = '';
  while (autor.isEmpty) {
    stdout.write('Autor: ');
    autor = stdin.readLineSync()?.trim() ?? '';
    if (autor.isEmpty) print('⚠ El autor no puede estar vacío. Intente de nuevo.');
  }

  // Año
  int? anio;
  while (anio == null || anio < 0) {
    stdout.write('Año de publicación: ');
    anio = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (anio == null || anio < 0) print('⚠ El año debe ser un número válido. Intente de nuevo.');
  }

  biblioteca.add({
    'titulo': titulo,
    'autor': autor,
    'anio': anio,
  });

  print('');
  print('✔ Libro "$titulo" agregado exitosamente. ID asignado: ${biblioteca.length}');
}
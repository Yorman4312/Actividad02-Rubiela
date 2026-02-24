// 2. LISTAR LIBROS
void listarLibros(List<Map<String, dynamic>> biblioteca) {
  print('');
  print('--- Lista de Libros Registrados ---');

  if (biblioteca.isEmpty) {
    print('No hay libros registrados en la biblioteca.');
    return;
  }

  print('');
  print(' ID  | Título                           | Autor                    | Año  ');
  print('-----|----------------------------------|--------------------------|------');

  for (int i = 0; i < biblioteca.length; i++) {
    Map<String, dynamic> libro = biblioteca[i];
    String id     = (i + 1).toString().padLeft(3);
    String titulo = libro['titulo'].toString().padRight(32);
    String autor  = libro['autor'].toString().padRight(24);
    String anio   = libro['anio'].toString();
    print(' $id | $titulo | $autor | $anio');
  }

  print('');
  print('Total de libros: ${biblioteca.length}');
}
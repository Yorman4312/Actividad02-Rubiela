import 'dart:io';
import 'create.dart';
import 'read.dart';
import 'update.dart';
import 'delete.dart';

// Lista principal compartida con todos los archivos por referencia
List<Map<String, dynamic>> biblioteca = [];

// Limpia la consola
void limpiarConsola() {
  if (Platform.isWindows) {
    Process.runSync('cls', [], runInShell: true);
  } else {
    stdout.write('\x1B[2J\x1B[H');
  }
}

void main() {
  int opcion = 0;

  print('===========================================');
  print('SISTEMA DE GESTIÓN DE CÁTALOGO DE PELÍCULAS');
  print('===========================================');

  while (opcion != 5) {
    print('');
    print('---------- MENÚ PRINCIPAL ----------');
    print(' 1. Agregar película');
    print(' 2. Listar películas');
    print(' 3. Actualizar película');
    print(' 4. Eliminar película');
    print(' 5. Salir');
    print('-------------------------------------');
    stdout.write(' Seleccione una opción: ');

    opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (opcion) {
      case 1:
        agregarLibro(biblioteca);
        limpiarConsola();
        break;
      case 2:
        listarLibros(biblioteca);
        stdout.write('\nPresione ENTER para continuar...');
        stdin.readLineSync();
        limpiarConsola();
        break;
      case 3:
        actualizarLibro(biblioteca);
        limpiarConsola();
        break;
      case 4:
        eliminarLibro(biblioteca);
        limpiarConsola();
        break;
      case 5:
        limpiarConsola();
        print('==========================================');
        print('   Gracias por usar el sistema. ¡Hasta luego!');
        print('==========================================');
        break;
      default:
        print('⚠ Opción no válida. Por favor ingrese un número del 1 al 5.');
        break;
    }
  }
}
// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<ItemPedidoStruct>> actualizarCarrito(
  List<ItemPedidoStruct> carrito,
  DocumentReference productoRef,
  String nombre,
  double precio,
  int cantidad,
) async {
  // Copia de la lista para no mutar la original
  final nuevo = List<ItemPedidoStruct>.from(carrito);

  final index = nuevo.indexWhere((i) => i.productoRef == productoRef);

  if (cantidad <= 0) {
    // Si la cantidad es 0, se quita del carrito
    if (index != -1) nuevo.removeAt(index);
  } else {
    final item = ItemPedidoStruct(
      productoRef: productoRef,
      nombre: nombre,
      precio: precio,
      cantidad: cantidad,
      subtotal: precio * cantidad,
    );

    if (index != -1) {
      nuevo[index] = item; // actualizar
    } else {
      nuevo.add(item); // agregar
    }
  }

  return nuevo;
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!

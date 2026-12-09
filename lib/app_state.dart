import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<ItemPedidoStruct> _carrito = [];
  List<ItemPedidoStruct> get carrito => _carrito;
  set carrito(List<ItemPedidoStruct> value) {
    _carrito = value;
  }

  void addToCarrito(ItemPedidoStruct value) {
    carrito.add(value);
  }

  void removeFromCarrito(ItemPedidoStruct value) {
    carrito.remove(value);
  }

  void removeAtIndexFromCarrito(int index) {
    carrito.removeAt(index);
  }

  void updateCarritoAtIndex(
    int index,
    ItemPedidoStruct Function(ItemPedidoStruct) updateFn,
  ) {
    carrito[index] = updateFn(_carrito[index]);
  }

  void insertAtIndexInCarrito(int index, ItemPedidoStruct value) {
    carrito.insert(index, value);
  }

  double _totalCarrito = 0.0;
  double get totalCarrito => _totalCarrito;
  set totalCarrito(double value) {
    _totalCarrito = value;
  }
}

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ItemPedidoStruct extends FFFirebaseStruct {
  ItemPedidoStruct({
    DocumentReference? productoRef,
    double? precio,
    int? cantidad,
    double? subtotal,
    String? nombre,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _productoRef = productoRef,
        _precio = precio,
        _cantidad = cantidad,
        _subtotal = subtotal,
        _nombre = nombre,
        super(firestoreUtilData);

  // "producto_ref" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  set productoRef(DocumentReference? val) => _productoRef = val;

  bool hasProductoRef() => _productoRef != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  set precio(double? val) => _precio = val;

  void incrementPrecio(double amount) => precio = precio + amount;

  bool hasPrecio() => _precio != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  set cantidad(int? val) => _cantidad = val;

  void incrementCantidad(int amount) => cantidad = cantidad + amount;

  bool hasCantidad() => _cantidad != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  set subtotal(double? val) => _subtotal = val;

  void incrementSubtotal(double amount) => subtotal = subtotal + amount;

  bool hasSubtotal() => _subtotal != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  static ItemPedidoStruct fromMap(Map<String, dynamic> data) =>
      ItemPedidoStruct(
        productoRef: data['producto_ref'] as DocumentReference?,
        precio: castToType<double>(data['precio']),
        cantidad: castToType<int>(data['cantidad']),
        subtotal: castToType<double>(data['subtotal']),
        nombre: data['nombre'] as String?,
      );

  static ItemPedidoStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemPedidoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'producto_ref': _productoRef,
        'precio': _precio,
        'cantidad': _cantidad,
        'subtotal': _subtotal,
        'nombre': _nombre,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'producto_ref': serializeParam(
          _productoRef,
          ParamType.DocumentReference,
        ),
        'precio': serializeParam(
          _precio,
          ParamType.double,
        ),
        'cantidad': serializeParam(
          _cantidad,
          ParamType.int,
        ),
        'subtotal': serializeParam(
          _subtotal,
          ParamType.double,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
      }.withoutNulls;

  static ItemPedidoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemPedidoStruct(
        productoRef: deserializeParam(
          data['producto_ref'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['productos'],
        ),
        precio: deserializeParam(
          data['precio'],
          ParamType.double,
          false,
        ),
        cantidad: deserializeParam(
          data['cantidad'],
          ParamType.int,
          false,
        ),
        subtotal: deserializeParam(
          data['subtotal'],
          ParamType.double,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ItemPedidoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemPedidoStruct &&
        productoRef == other.productoRef &&
        precio == other.precio &&
        cantidad == other.cantidad &&
        subtotal == other.subtotal &&
        nombre == other.nombre;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([productoRef, precio, cantidad, subtotal, nombre]);
}

ItemPedidoStruct createItemPedidoStruct({
  DocumentReference? productoRef,
  double? precio,
  int? cantidad,
  double? subtotal,
  String? nombre,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ItemPedidoStruct(
      productoRef: productoRef,
      precio: precio,
      cantidad: cantidad,
      subtotal: subtotal,
      nombre: nombre,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ItemPedidoStruct? updateItemPedidoStruct(
  ItemPedidoStruct? itemPedido, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    itemPedido
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addItemPedidoStructData(
  Map<String, dynamic> firestoreData,
  ItemPedidoStruct? itemPedido,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (itemPedido == null) {
    return;
  }
  if (itemPedido.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && itemPedido.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final itemPedidoData = getItemPedidoFirestoreData(itemPedido, forFieldValue);
  final nestedData = itemPedidoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = itemPedido.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getItemPedidoFirestoreData(
  ItemPedidoStruct? itemPedido, [
  bool forFieldValue = false,
]) {
  if (itemPedido == null) {
    return {};
  }
  final firestoreData = mapToFirestore(itemPedido.toMap());

  // Add any Firestore field values
  mapToFirestore(itemPedido.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getItemPedidoListFirestoreData(
  List<ItemPedidoStruct>? itemPedidos,
) =>
    itemPedidos?.map((e) => getItemPedidoFirestoreData(e, true)).toList() ?? [];

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuario_id" field.
  DocumentReference? _usuarioId;
  DocumentReference? get usuarioId => _usuarioId;
  bool hasUsuarioId() => _usuarioId != null;

  // "fecha_creacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "metodo_pago" field.
  String? _metodoPago;
  String get metodoPago => _metodoPago ?? '';
  bool hasMetodoPago() => _metodoPago != null;

  // "items" field.
  List<ItemPedidoStruct>? _items;
  List<ItemPedidoStruct> get items => _items ?? const [];
  bool hasItems() => _items != null;

  // "creadoPor" field.
  String? _creadoPor;
  String get creadoPor => _creadoPor ?? '';
  bool hasCreadoPor() => _creadoPor != null;

  void _initializeFields() {
    _usuarioId = snapshotData['usuario_id'] as DocumentReference?;
    _fechaCreacion = snapshotData['fecha_creacion'] as DateTime?;
    _estado = snapshotData['estado'] as String?;
    _total = castToType<double>(snapshotData['total']);
    _metodoPago = snapshotData['metodo_pago'] as String?;
    _items = getStructList(
      snapshotData['items'],
      ItemPedidoStruct.fromMap,
    );
    _creadoPor = snapshotData['creadoPor'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidosRecordData({
  DocumentReference? usuarioId,
  DateTime? fechaCreacion,
  String? estado,
  double? total,
  String? metodoPago,
  String? creadoPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuario_id': usuarioId,
      'fecha_creacion': fechaCreacion,
      'estado': estado,
      'total': total,
      'metodo_pago': metodoPago,
      'creadoPor': creadoPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    const listEquality = ListEquality();
    return e1?.usuarioId == e2?.usuarioId &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.estado == e2?.estado &&
        e1?.total == e2?.total &&
        e1?.metodoPago == e2?.metodoPago &&
        listEquality.equals(e1?.items, e2?.items) &&
        e1?.creadoPor == e2?.creadoPor;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality().hash([
        e?.usuarioId,
        e?.fechaCreacion,
        e?.estado,
        e?.total,
        e?.metodoPago,
        const ListEquality().hash(e?.items),
        e?.creadoPor
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}

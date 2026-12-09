import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsuariosRecord extends FirestoreRecord {
  UsuariosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "correo" field.
  String? _correo;
  String get correo => _correo ?? '';
  bool hasCorreo() => _correo != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "fecha_creacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "esAdmin" field.
  bool? _esAdmin;
  bool get esAdmin => _esAdmin ?? false;
  bool hasEsAdmin() => _esAdmin != null;

  void _initializeFields() {
    _correo = snapshotData['correo'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _fechaCreacion = snapshotData['fecha_creacion'] as DateTime?;
    _telefono = snapshotData['telefono'] as String?;
    _nombre = snapshotData['nombre'] as String?;
    _esAdmin = snapshotData['esAdmin'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('usuarios');

  static Stream<UsuariosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsuariosRecord.fromSnapshot(s));

  static Future<UsuariosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsuariosRecord.fromSnapshot(s));

  static UsuariosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UsuariosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsuariosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsuariosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsuariosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsuariosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsuariosRecordData({
  String? correo,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? fechaCreacion,
  String? telefono,
  String? nombre,
  bool? esAdmin,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'correo': correo,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'fecha_creacion': fechaCreacion,
      'telefono': telefono,
      'nombre': nombre,
      'esAdmin': esAdmin,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsuariosRecordDocumentEquality implements Equality<UsuariosRecord> {
  const UsuariosRecordDocumentEquality();

  @override
  bool equals(UsuariosRecord? e1, UsuariosRecord? e2) {
    return e1?.correo == e2?.correo &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.telefono == e2?.telefono &&
        e1?.nombre == e2?.nombre &&
        e1?.esAdmin == e2?.esAdmin;
  }

  @override
  int hash(UsuariosRecord? e) => const ListEquality().hash([
        e?.correo,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.fechaCreacion,
        e?.telefono,
        e?.nombre,
        e?.esAdmin
      ]);

  @override
  bool isValidKey(Object? o) => o is UsuariosRecord;
}

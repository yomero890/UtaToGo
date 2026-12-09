// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CategoriaStruct extends FFFirebaseStruct {
  CategoriaStruct({
    DocumentReference? categoriaRef,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _categoriaRef = categoriaRef,
        super(firestoreUtilData);

  // "categoriaRef" field.
  DocumentReference? _categoriaRef;
  DocumentReference? get categoriaRef => _categoriaRef;
  set categoriaRef(DocumentReference? val) => _categoriaRef = val;

  bool hasCategoriaRef() => _categoriaRef != null;

  static CategoriaStruct fromMap(Map<String, dynamic> data) => CategoriaStruct(
        categoriaRef: data['categoriaRef'] as DocumentReference?,
      );

  static CategoriaStruct? maybeFromMap(dynamic data) => data is Map
      ? CategoriaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'categoriaRef': _categoriaRef,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'categoriaRef': serializeParam(
          _categoriaRef,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static CategoriaStruct fromSerializableMap(Map<String, dynamic> data) =>
      CategoriaStruct(
        categoriaRef: deserializeParam(
          data['categoriaRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['categorias'],
        ),
      );

  @override
  String toString() => 'CategoriaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CategoriaStruct && categoriaRef == other.categoriaRef;
  }

  @override
  int get hashCode => const ListEquality().hash([categoriaRef]);
}

CategoriaStruct createCategoriaStruct({
  DocumentReference? categoriaRef,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CategoriaStruct(
      categoriaRef: categoriaRef,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CategoriaStruct? updateCategoriaStruct(
  CategoriaStruct? categoria, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    categoria
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCategoriaStructData(
  Map<String, dynamic> firestoreData,
  CategoriaStruct? categoria,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (categoria == null) {
    return;
  }
  if (categoria.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && categoria.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final categoriaData = getCategoriaFirestoreData(categoria, forFieldValue);
  final nestedData = categoriaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = categoria.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCategoriaFirestoreData(
  CategoriaStruct? categoria, [
  bool forFieldValue = false,
]) {
  if (categoria == null) {
    return {};
  }
  final firestoreData = mapToFirestore(categoria.toMap());

  // Add any Firestore field values
  mapToFirestore(categoria.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCategoriaListFirestoreData(
  List<CategoriaStruct>? categorias,
) =>
    categorias?.map((e) => getCategoriaFirestoreData(e, true)).toList() ?? [];

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ActiviteRecord extends FirestoreRecord {
  ActiviteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "duree" field.
  String? _duree;
  String get duree => _duree ?? '';
  bool hasDuree() => _duree != null;

  // "calories" field.
  String? _calories;
  String get calories => _calories ?? '';
  bool hasCalories() => _calories != null;

  // "dateactivite" field.
  DateTime? _dateactivite;
  DateTime? get dateactivite => _dateactivite;
  bool hasDateactivite() => _dateactivite != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "intensite" field.
  String? _intensite;
  String get intensite => _intensite ?? '';
  bool hasIntensite() => _intensite != null;

  // "lieu" field.
  String? _lieu;
  String get lieu => _lieu ?? '';
  bool hasLieu() => _lieu != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _type = snapshotData['type'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _duree = snapshotData['duree'] as String?;
    _calories = snapshotData['calories'] as String?;
    _dateactivite = snapshotData['dateactivite'] as DateTime?;
    _description = snapshotData['description'] as String?;
    _intensite = snapshotData['intensite'] as String?;
    _lieu = snapshotData['lieu'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('activite')
          : FirebaseFirestore.instance.collectionGroup('activite');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('activite').doc(id);

  static Stream<ActiviteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ActiviteRecord.fromSnapshot(s));

  static Future<ActiviteRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ActiviteRecord.fromSnapshot(s));

  static ActiviteRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ActiviteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ActiviteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ActiviteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ActiviteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ActiviteRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createActiviteRecordData({
  String? type,
  DateTime? createdAt,
  String? duree,
  String? calories,
  DateTime? dateactivite,
  String? description,
  String? intensite,
  String? lieu,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'type': type,
      'createdAt': createdAt,
      'duree': duree,
      'calories': calories,
      'dateactivite': dateactivite,
      'description': description,
      'intensite': intensite,
      'lieu': lieu,
    }.withoutNulls,
  );

  return firestoreData;
}

class ActiviteRecordDocumentEquality implements Equality<ActiviteRecord> {
  const ActiviteRecordDocumentEquality();

  @override
  bool equals(ActiviteRecord? e1, ActiviteRecord? e2) {
    return e1?.type == e2?.type &&
        e1?.createdAt == e2?.createdAt &&
        e1?.duree == e2?.duree &&
        e1?.calories == e2?.calories &&
        e1?.dateactivite == e2?.dateactivite &&
        e1?.description == e2?.description &&
        e1?.intensite == e2?.intensite &&
        e1?.lieu == e2?.lieu;
  }

  @override
  int hash(ActiviteRecord? e) => const ListEquality().hash([
        e?.type,
        e?.createdAt,
        e?.duree,
        e?.calories,
        e?.dateactivite,
        e?.description,
        e?.intensite,
        e?.lieu
      ]);

  @override
  bool isValidKey(Object? o) => o is ActiviteRecord;
}

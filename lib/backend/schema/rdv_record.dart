import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RdvRecord extends FirestoreRecord {
  RdvRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dateRdv" field.
  DateTime? _dateRdv;
  DateTime? get dateRdv => _dateRdv;
  bool hasDateRdv() => _dateRdv != null;

  // "motif" field.
  String? _motif;
  String get motif => _motif ?? '';
  bool hasMotif() => _motif != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _dateRdv = snapshotData['dateRdv'] as DateTime?;
    _motif = snapshotData['motif'] as String?;
    _statut = snapshotData['statut'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _age = castToType<int>(snapshotData['age']);
    _gender = snapshotData['gender'] as String?;
    _type = snapshotData['type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Rdv');

  static Stream<RdvRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RdvRecord.fromSnapshot(s));

  static Future<RdvRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RdvRecord.fromSnapshot(s));

  static RdvRecord fromSnapshot(DocumentSnapshot snapshot) => RdvRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RdvRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RdvRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RdvRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RdvRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRdvRecordData({
  DateTime? dateRdv,
  String? motif,
  String? statut,
  DateTime? createdAt,
  int? age,
  String? gender,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dateRdv': dateRdv,
      'motif': motif,
      'statut': statut,
      'createdAt': createdAt,
      'age': age,
      'gender': gender,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class RdvRecordDocumentEquality implements Equality<RdvRecord> {
  const RdvRecordDocumentEquality();

  @override
  bool equals(RdvRecord? e1, RdvRecord? e2) {
    return e1?.dateRdv == e2?.dateRdv &&
        e1?.motif == e2?.motif &&
        e1?.statut == e2?.statut &&
        e1?.createdAt == e2?.createdAt &&
        e1?.age == e2?.age &&
        e1?.gender == e2?.gender &&
        e1?.type == e2?.type;
  }

  @override
  int hash(RdvRecord? e) => const ListEquality().hash([
        e?.dateRdv,
        e?.motif,
        e?.statut,
        e?.createdAt,
        e?.age,
        e?.gender,
        e?.type
      ]);

  @override
  bool isValidKey(Object? o) => o is RdvRecord;
}

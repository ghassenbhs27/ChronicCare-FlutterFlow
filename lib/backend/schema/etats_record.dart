import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EtatsRecord extends FirestoreRecord {
  EtatsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "valeur" field.
  String? _valeur;
  String get valeur => _valeur ?? '';
  bool hasValeur() => _valeur != null;

  // "dateReleve" field.
  DateTime? _dateReleve;
  DateTime? get dateReleve => _dateReleve;
  bool hasDateReleve() => _dateReleve != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "temperature" field.
  double? _temperature;
  double get temperature => _temperature ?? 0.0;
  bool hasTemperature() => _temperature != null;

  void _initializeFields() {
    _valeur = snapshotData['valeur'] as String?;
    _dateReleve = snapshotData['dateReleve'] as DateTime?;
    _notes = snapshotData['notes'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _type = snapshotData['type'] as String?;
    _temperature = castToType<double>(snapshotData['temperature']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('etats');

  static Stream<EtatsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EtatsRecord.fromSnapshot(s));

  static Future<EtatsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EtatsRecord.fromSnapshot(s));

  static EtatsRecord fromSnapshot(DocumentSnapshot snapshot) => EtatsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EtatsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EtatsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EtatsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EtatsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEtatsRecordData({
  String? valeur,
  DateTime? dateReleve,
  String? notes,
  DateTime? createdAt,
  String? type,
  double? temperature,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'valeur': valeur,
      'dateReleve': dateReleve,
      'notes': notes,
      'createdAt': createdAt,
      'type': type,
      'temperature': temperature,
    }.withoutNulls,
  );

  return firestoreData;
}

class EtatsRecordDocumentEquality implements Equality<EtatsRecord> {
  const EtatsRecordDocumentEquality();

  @override
  bool equals(EtatsRecord? e1, EtatsRecord? e2) {
    return e1?.valeur == e2?.valeur &&
        e1?.dateReleve == e2?.dateReleve &&
        e1?.notes == e2?.notes &&
        e1?.createdAt == e2?.createdAt &&
        e1?.type == e2?.type &&
        e1?.temperature == e2?.temperature;
  }

  @override
  int hash(EtatsRecord? e) => const ListEquality().hash([
        e?.valeur,
        e?.dateReleve,
        e?.notes,
        e?.createdAt,
        e?.type,
        e?.temperature
      ]);

  @override
  bool isValidKey(Object? o) => o is EtatsRecord;
}

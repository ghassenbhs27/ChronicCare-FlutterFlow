import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ConsultationRecord extends FirestoreRecord {
  ConsultationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  // "diagnostic" field.
  String? _diagnostic;
  String get diagnostic => _diagnostic ?? '';
  bool hasDiagnostic() => _diagnostic != null;

  // "dateConsultation" field.
  DateTime? _dateConsultation;
  DateTime? get dateConsultation => _dateConsultation;
  bool hasDateConsultation() => _dateConsultation != null;

  // "rdv" field.
  DocumentReference? _rdv;
  DocumentReference? get rdv => _rdv;
  bool hasRdv() => _rdv != null;

  void _initializeFields() {
    _notes = snapshotData['notes'] as String?;
    _diagnostic = snapshotData['diagnostic'] as String?;
    _dateConsultation = snapshotData['dateConsultation'] as DateTime?;
    _rdv = snapshotData['rdv'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Consultation');

  static Stream<ConsultationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConsultationRecord.fromSnapshot(s));

  static Future<ConsultationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConsultationRecord.fromSnapshot(s));

  static ConsultationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConsultationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConsultationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConsultationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConsultationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConsultationRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createConsultationRecordData({
  String? notes,
  String? diagnostic,
  DateTime? dateConsultation,
  DocumentReference? rdv,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'notes': notes,
      'diagnostic': diagnostic,
      'dateConsultation': dateConsultation,
      'rdv': rdv,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConsultationRecordDocumentEquality
    implements Equality<ConsultationRecord> {
  const ConsultationRecordDocumentEquality();

  @override
  bool equals(ConsultationRecord? e1, ConsultationRecord? e2) {
    return e1?.notes == e2?.notes &&
        e1?.diagnostic == e2?.diagnostic &&
        e1?.dateConsultation == e2?.dateConsultation &&
        e1?.rdv == e2?.rdv;
  }

  @override
  int hash(ConsultationRecord? e) => const ListEquality()
      .hash([e?.notes, e?.diagnostic, e?.dateConsultation, e?.rdv]);

  @override
  bool isValidKey(Object? o) => o is ConsultationRecord;
}

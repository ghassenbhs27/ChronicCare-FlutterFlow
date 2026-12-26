import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecetteRecord extends FirestoreRecord {
  RecetteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  bool hasTitre() => _titre != null;

  // "contenue" field.
  String? _contenue;
  String get contenue => _contenue ?? '';
  bool hasContenue() => _contenue != null;

  // "conseil" field.
  String? _conseil;
  String get conseil => _conseil ?? '';
  bool hasConseil() => _conseil != null;

  // "temps" field.
  String? _temps;
  String get temps => _temps ?? '';
  bool hasTemps() => _temps != null;

  // "repasRef" field.
  DocumentReference? _repasRef;
  DocumentReference? get repasRef => _repasRef;
  bool hasRepasRef() => _repasRef != null;

  // "favoris" field.
  List<DocumentReference>? _favoris;
  List<DocumentReference> get favoris => _favoris ?? const [];
  bool hasFavoris() => _favoris != null;

  void _initializeFields() {
    _titre = snapshotData['titre'] as String?;
    _contenue = snapshotData['contenue'] as String?;
    _conseil = snapshotData['conseil'] as String?;
    _temps = snapshotData['temps'] as String?;
    _repasRef = snapshotData['repasRef'] as DocumentReference?;
    _favoris = getDataList(snapshotData['favoris']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('recette');

  static Stream<RecetteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RecetteRecord.fromSnapshot(s));

  static Future<RecetteRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RecetteRecord.fromSnapshot(s));

  static RecetteRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RecetteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RecetteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RecetteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RecetteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RecetteRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRecetteRecordData({
  String? titre,
  String? contenue,
  String? conseil,
  String? temps,
  DocumentReference? repasRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titre': titre,
      'contenue': contenue,
      'conseil': conseil,
      'temps': temps,
      'repasRef': repasRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class RecetteRecordDocumentEquality implements Equality<RecetteRecord> {
  const RecetteRecordDocumentEquality();

  @override
  bool equals(RecetteRecord? e1, RecetteRecord? e2) {
    const listEquality = ListEquality();
    return e1?.titre == e2?.titre &&
        e1?.contenue == e2?.contenue &&
        e1?.conseil == e2?.conseil &&
        e1?.temps == e2?.temps &&
        e1?.repasRef == e2?.repasRef &&
        listEquality.equals(e1?.favoris, e2?.favoris);
  }

  @override
  int hash(RecetteRecord? e) => const ListEquality().hash([
        e?.titre,
        e?.contenue,
        e?.conseil,
        e?.temps,
        e?.repasRef,
        const ListEquality().hash(e?.favoris)
      ]);

  @override
  bool isValidKey(Object? o) => o is RecetteRecord;
}

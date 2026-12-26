import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodEntriesRecord extends FirestoreRecord {
  FoodEntriesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "glycemie" field.
  int? _glycemie;
  int get glycemie => _glycemie ?? 0;
  bool hasGlycemie() => _glycemie != null;

  // "tension" field.
  int? _tension;
  int get tension => _tension ?? 0;
  bool hasTension() => _tension != null;

  // "MaladieChronique" field.
  String? _maladieChronique;
  String get maladieChronique => _maladieChronique ?? '';
  bool hasMaladieChronique() => _maladieChronique != null;

  // "Contenudurepas" field.
  String? _contenudurepas;
  String get contenudurepas => _contenudurepas ?? '';
  bool hasContenudurepas() => _contenudurepas != null;

  // "mealtype" field.
  String? _mealtype;
  String get mealtype => _mealtype ?? '';
  bool hasMealtype() => _mealtype != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "calories" field.
  int? _calories;
  int get calories => _calories ?? 0;
  bool hasCalories() => _calories != null;

  void _initializeFields() {
    _glycemie = castToType<int>(snapshotData['glycemie']);
    _tension = castToType<int>(snapshotData['tension']);
    _maladieChronique = snapshotData['MaladieChronique'] as String?;
    _contenudurepas = snapshotData['Contenudurepas'] as String?;
    _mealtype = snapshotData['mealtype'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _calories = castToType<int>(snapshotData['calories']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('food_entries');

  static Stream<FoodEntriesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FoodEntriesRecord.fromSnapshot(s));

  static Future<FoodEntriesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FoodEntriesRecord.fromSnapshot(s));

  static FoodEntriesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FoodEntriesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FoodEntriesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FoodEntriesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FoodEntriesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FoodEntriesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createFoodEntriesRecordData({
  int? glycemie,
  int? tension,
  String? maladieChronique,
  String? contenudurepas,
  String? mealtype,
  DateTime? date,
  int? calories,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'glycemie': glycemie,
      'tension': tension,
      'MaladieChronique': maladieChronique,
      'Contenudurepas': contenudurepas,
      'mealtype': mealtype,
      'date': date,
      'calories': calories,
    }.withoutNulls,
  );

  return firestoreData;
}

class FoodEntriesRecordDocumentEquality implements Equality<FoodEntriesRecord> {
  const FoodEntriesRecordDocumentEquality();

  @override
  bool equals(FoodEntriesRecord? e1, FoodEntriesRecord? e2) {
    return e1?.glycemie == e2?.glycemie &&
        e1?.tension == e2?.tension &&
        e1?.maladieChronique == e2?.maladieChronique &&
        e1?.contenudurepas == e2?.contenudurepas &&
        e1?.mealtype == e2?.mealtype &&
        e1?.date == e2?.date &&
        e1?.calories == e2?.calories;
  }

  @override
  int hash(FoodEntriesRecord? e) => const ListEquality().hash([
        e?.glycemie,
        e?.tension,
        e?.maladieChronique,
        e?.contenudurepas,
        e?.mealtype,
        e?.date,
        e?.calories
      ]);

  @override
  bool isValidKey(Object? o) => o is FoodEntriesRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsRecord extends FirestoreRecord {
  EventsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "participants" field.
  List<String>? _participants;
  List<String> get participants => _participants ?? const [];
  bool hasParticipants() => _participants != null;

  // "participants_count" field.
  int? _participantsCount;
  int get participantsCount => _participantsCount ?? 0;
  bool hasParticipantsCount() => _participantsCount != null;

  // "coach_name" field.
  String? _coachName;
  String get coachName => _coachName ?? '';
  bool hasCoachName() => _coachName != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "ratings" field.
  List<DocumentReference>? _ratings;
  List<DocumentReference> get ratings => _ratings ?? const [];
  bool hasRatings() => _ratings != null;

  // "stars" field.
  int? _stars;
  int get stars => _stars ?? 0;
  bool hasStars() => _stars != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _participants = getDataList(snapshotData['participants']);
    _participantsCount = castToType<int>(snapshotData['participants_count']);
    _coachName = snapshotData['coach_name'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _ratings = getDataList(snapshotData['ratings']);
    _stars = castToType<int>(snapshotData['stars']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events');

  static Stream<EventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsRecord.fromSnapshot(s));

  static Future<EventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsRecord.fromSnapshot(s));

  static EventsRecord fromSnapshot(DocumentSnapshot snapshot) => EventsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEventsRecordData({
  String? name,
  String? description,
  DateTime? date,
  int? participantsCount,
  String? coachName,
  DateTime? createdAt,
  int? stars,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'date': date,
      'participants_count': participantsCount,
      'coach_name': coachName,
      'created_at': createdAt,
      'stars': stars,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventsRecordDocumentEquality implements Equality<EventsRecord> {
  const EventsRecordDocumentEquality();

  @override
  bool equals(EventsRecord? e1, EventsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.date == e2?.date &&
        listEquality.equals(e1?.participants, e2?.participants) &&
        e1?.participantsCount == e2?.participantsCount &&
        e1?.coachName == e2?.coachName &&
        e1?.createdAt == e2?.createdAt &&
        listEquality.equals(e1?.ratings, e2?.ratings) &&
        e1?.stars == e2?.stars;
  }

  @override
  int hash(EventsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.date,
        const ListEquality().hash(e?.participants),
        e?.participantsCount,
        e?.coachName,
        e?.createdAt,
        const ListEquality().hash(e?.ratings),
        e?.stars
      ]);

  @override
  bool isValidKey(Object? o) => o is EventsRecord;
}

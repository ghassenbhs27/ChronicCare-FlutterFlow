import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostsRecord extends FirestoreRecord {
  PostsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "topic" field.
  String? _topic;
  String get topic => _topic ?? '';
  bool hasTopic() => _topic != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "likes" field.
  int? _likes;
  int get likes => _likes ?? 0;
  bool hasLikes() => _likes != null;

  // "views" field.
  int? _views;
  int get views => _views ?? 0;
  bool hasViews() => _views != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "imageurl" field.
  String? _imageurl;
  String get imageurl => _imageurl ?? '';
  bool hasImageurl() => _imageurl != null;

  void _initializeFields() {
    _topic = snapshotData['topic'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _content = snapshotData['content'] as String?;
    _category = snapshotData['category'] as String?;
    _likes = castToType<int>(snapshotData['likes']);
    _views = castToType<int>(snapshotData['views']);
    _image = snapshotData['image'] as String?;
    _imageurl = snapshotData['imageurl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('posts');

  static Stream<PostsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostsRecord.fromSnapshot(s));

  static Future<PostsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostsRecord.fromSnapshot(s));

  static PostsRecord fromSnapshot(DocumentSnapshot snapshot) => PostsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPostsRecordData({
  String? topic,
  DateTime? date,
  String? content,
  String? category,
  int? likes,
  int? views,
  String? image,
  String? imageurl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'topic': topic,
      'date': date,
      'content': content,
      'category': category,
      'likes': likes,
      'views': views,
      'image': image,
      'imageurl': imageurl,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostsRecordDocumentEquality implements Equality<PostsRecord> {
  const PostsRecordDocumentEquality();

  @override
  bool equals(PostsRecord? e1, PostsRecord? e2) {
    return e1?.topic == e2?.topic &&
        e1?.date == e2?.date &&
        e1?.content == e2?.content &&
        e1?.category == e2?.category &&
        e1?.likes == e2?.likes &&
        e1?.views == e2?.views &&
        e1?.image == e2?.image &&
        e1?.imageurl == e2?.imageurl;
  }

  @override
  int hash(PostsRecord? e) => const ListEquality().hash([
        e?.topic,
        e?.date,
        e?.content,
        e?.category,
        e?.likes,
        e?.views,
        e?.image,
        e?.imageurl
      ]);

  @override
  bool isValidKey(Object? o) => o is PostsRecord;
}

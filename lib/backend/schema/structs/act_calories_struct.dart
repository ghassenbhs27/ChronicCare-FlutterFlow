// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ActCaloriesStruct extends FFFirebaseStruct {
  ActCaloriesStruct({
    String? name,
    int? caloriesPerHour,
    int? durationMinutes,
    int? totalCalories,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _caloriesPerHour = caloriesPerHour,
        _durationMinutes = durationMinutes,
        _totalCalories = totalCalories,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "calories_per_hour" field.
  int? _caloriesPerHour;
  int get caloriesPerHour => _caloriesPerHour ?? 0;
  set caloriesPerHour(int? val) => _caloriesPerHour = val;

  void incrementCaloriesPerHour(int amount) =>
      caloriesPerHour = caloriesPerHour + amount;

  bool hasCaloriesPerHour() => _caloriesPerHour != null;

  // "duration_minutes" field.
  int? _durationMinutes;
  int get durationMinutes => _durationMinutes ?? 0;
  set durationMinutes(int? val) => _durationMinutes = val;

  void incrementDurationMinutes(int amount) =>
      durationMinutes = durationMinutes + amount;

  bool hasDurationMinutes() => _durationMinutes != null;

  // "total_calories" field.
  int? _totalCalories;
  int get totalCalories => _totalCalories ?? 0;
  set totalCalories(int? val) => _totalCalories = val;

  void incrementTotalCalories(int amount) =>
      totalCalories = totalCalories + amount;

  bool hasTotalCalories() => _totalCalories != null;

  static ActCaloriesStruct fromMap(Map<String, dynamic> data) =>
      ActCaloriesStruct(
        name: data['name'] as String?,
        caloriesPerHour: castToType<int>(data['calories_per_hour']),
        durationMinutes: castToType<int>(data['duration_minutes']),
        totalCalories: castToType<int>(data['total_calories']),
      );

  static ActCaloriesStruct? maybeFromMap(dynamic data) => data is Map
      ? ActCaloriesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'calories_per_hour': _caloriesPerHour,
        'duration_minutes': _durationMinutes,
        'total_calories': _totalCalories,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'calories_per_hour': serializeParam(
          _caloriesPerHour,
          ParamType.int,
        ),
        'duration_minutes': serializeParam(
          _durationMinutes,
          ParamType.int,
        ),
        'total_calories': serializeParam(
          _totalCalories,
          ParamType.int,
        ),
      }.withoutNulls;

  static ActCaloriesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ActCaloriesStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        caloriesPerHour: deserializeParam(
          data['calories_per_hour'],
          ParamType.int,
          false,
        ),
        durationMinutes: deserializeParam(
          data['duration_minutes'],
          ParamType.int,
          false,
        ),
        totalCalories: deserializeParam(
          data['total_calories'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ActCaloriesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ActCaloriesStruct &&
        name == other.name &&
        caloriesPerHour == other.caloriesPerHour &&
        durationMinutes == other.durationMinutes &&
        totalCalories == other.totalCalories;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([name, caloriesPerHour, durationMinutes, totalCalories]);
}

ActCaloriesStruct createActCaloriesStruct({
  String? name,
  int? caloriesPerHour,
  int? durationMinutes,
  int? totalCalories,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ActCaloriesStruct(
      name: name,
      caloriesPerHour: caloriesPerHour,
      durationMinutes: durationMinutes,
      totalCalories: totalCalories,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ActCaloriesStruct? updateActCaloriesStruct(
  ActCaloriesStruct? actCalories, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    actCalories
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addActCaloriesStructData(
  Map<String, dynamic> firestoreData,
  ActCaloriesStruct? actCalories,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (actCalories == null) {
    return;
  }
  if (actCalories.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && actCalories.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final actCaloriesData =
      getActCaloriesFirestoreData(actCalories, forFieldValue);
  final nestedData =
      actCaloriesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = actCalories.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getActCaloriesFirestoreData(
  ActCaloriesStruct? actCalories, [
  bool forFieldValue = false,
]) {
  if (actCalories == null) {
    return {};
  }
  final firestoreData = mapToFirestore(actCalories.toMap());

  // Add any Firestore field values
  mapToFirestore(actCalories.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getActCaloriesListFirestoreData(
  List<ActCaloriesStruct>? actCaloriess,
) =>
    actCaloriess?.map((e) => getActCaloriesFirestoreData(e, true)).toList() ??
    [];

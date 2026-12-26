// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert' show utf8;
import 'package:download/download.dart';

Future exportCSV(List<RdvRecord> listdoc) async {
  // Add your function code here!
  listdoc = listdoc ?? [];

  String fileContent = "status, Date, Age ,Gender";

  listdoc.asMap().forEach((index, record) => fileContent = fileContent +
      "\n" +
      record.statut.toString() +
      "," +
      record.dateRdv.toString() +
      "," +
      record.age.toString() +
      "," +
      record.gender.toString());

  final fileName = "ListRendezVous" + DateTime.now().toString() + ".csv";
  var bytes = utf8.encode(fileContent);

  final stream = Stream.fromIterable(bytes);
  return download(stream, fileName);
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'patient_detail_event_widget.dart' show PatientDetailEventWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PatientDetailEventModel
    extends FlutterFlowModel<PatientDetailEventWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (WeatherAPI)] action in patient_detail_event widget.
  ApiCallResponse? apiResult1na;
  // Stores action output result for [Backend Call - API (BrevoMail)] action in ButtonPrimary widget.
  ApiCallResponse? apiResultoms;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

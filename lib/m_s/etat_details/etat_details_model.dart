import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'etat_details_widget.dart' show EtatDetailsWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EtatDetailsModel extends FlutterFlowModel<EtatDetailsWidget> {
  ///  Local state fields for this page.

  String analyse = 'waiting for ai analyses';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Grok)] action in EtatDetails widget.
  ApiCallResponse? apiResult58j;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

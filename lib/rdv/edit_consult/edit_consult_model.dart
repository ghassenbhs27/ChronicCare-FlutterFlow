import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'edit_consult_widget.dart' show EditConsultWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditConsultModel extends FlutterFlowModel<EditConsultWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for notes widget.
  FocusNode? notesFocusNode;
  TextEditingController? notesTextController;
  String? Function(BuildContext, String?)? notesTextControllerValidator;
  String? _notesTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Saisir les notes de consultation... is required';
    }

    return null;
  }

  // State field(s) for diagnostic widget.
  FocusNode? diagnosticFocusNode;
  TextEditingController? diagnosticTextController;
  String? Function(BuildContext, String?)? diagnosticTextControllerValidator;
  String? _diagnosticTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Saisir le diagnostic... is required';
    }

    return null;
  }

  // State field(s) for date widget.
  FocusNode? dateFocusNode;
  TextEditingController? dateTextController;
  String? Function(BuildContext, String?)? dateTextControllerValidator;
  String? _dateTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Sélectionner la date is required';
    }

    return null;
  }

  DateTime? datePicked;

  @override
  void initState(BuildContext context) {
    notesTextControllerValidator = _notesTextControllerValidator;
    diagnosticTextControllerValidator = _diagnosticTextControllerValidator;
    dateTextControllerValidator = _dateTextControllerValidator;
  }

  @override
  void dispose() {
    notesFocusNode?.dispose();
    notesTextController?.dispose();

    diagnosticFocusNode?.dispose();
    diagnosticTextController?.dispose();

    dateFocusNode?.dispose();
    dateTextController?.dispose();
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'modifier_repas_widget.dart' show ModifierRepasWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ModifierRepasModel extends FlutterFlowModel<ModifierRepasWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for type widget.
  String? typeValue;
  FormFieldController<String>? typeValueController;
  // State field(s) for contenus widget.
  FocusNode? contenusFocusNode1;
  TextEditingController? contenusTextController1;
  String? Function(BuildContext, String?)? contenusTextController1Validator;
  String? _contenusTextController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Décrivez le contenu de votre repas... is required';
    }

    return null;
  }

  // State field(s) for contenus widget.
  FocusNode? contenusFocusNode2;
  TextEditingController? contenusTextController2;
  String? Function(BuildContext, String?)? contenusTextController2Validator;
  // State field(s) for maladie widget.
  String? maladieValue;
  FormFieldController<String>? maladieValueController;
  // State field(s) for gym widget.
  FocusNode? gymFocusNode;
  TextEditingController? gymTextController;
  String? Function(BuildContext, String?)? gymTextControllerValidator;
  String? _gymTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: 120 is required';
    }

    return null;
  }

  // State field(s) for tension widget.
  FocusNode? tensionFocusNode;
  TextEditingController? tensionTextController;
  String? Function(BuildContext, String?)? tensionTextControllerValidator;
  String? _tensionTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: 120/80 is required';
    }

    return null;
  }

  DateTime? datePicked;

  @override
  void initState(BuildContext context) {
    contenusTextController1Validator = _contenusTextController1Validator;
    gymTextControllerValidator = _gymTextControllerValidator;
    tensionTextControllerValidator = _tensionTextControllerValidator;
  }

  @override
  void dispose() {
    contenusFocusNode1?.dispose();
    contenusTextController1?.dispose();

    contenusFocusNode2?.dispose();
    contenusTextController2?.dispose();

    gymFocusNode?.dispose();
    gymTextController?.dispose();

    tensionFocusNode?.dispose();
    tensionTextController?.dispose();
  }
}

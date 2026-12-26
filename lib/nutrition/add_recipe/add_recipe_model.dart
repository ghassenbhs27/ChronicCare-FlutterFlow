import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'add_recipe_widget.dart' show AddRecipeWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddRecipeModel extends FlutterFlowModel<AddRecipeWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for titre widget.
  FocusNode? titreFocusNode;
  TextEditingController? titreTextController;
  String? Function(BuildContext, String?)? titreTextControllerValidator;
  String? _titreTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: Tarte aux pommes maison is required';
    }

    return null;
  }

  // State field(s) for contenue widget.
  FocusNode? contenueFocusNode;
  TextEditingController? contenueTextController;
  String? Function(BuildContext, String?)? contenueTextControllerValidator;
  String? _contenueTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Décrivez les étapes de préparation... is required';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for temp widget.
  FocusNode? tempFocusNode;
  TextEditingController? tempTextController;
  String? Function(BuildContext, String?)? tempTextControllerValidator;
  String? _tempTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: 10:30 is required';
    }

    return null;
  }

  // State field(s) for conseil widget.
  FocusNode? conseilFocusNode;
  TextEditingController? conseilTextController;
  String? Function(BuildContext, String?)? conseilTextControllerValidator;
  String? _conseilTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Partagez vos conseils et astuces... is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    titreTextControllerValidator = _titreTextControllerValidator;
    contenueTextControllerValidator = _contenueTextControllerValidator;
    tempTextControllerValidator = _tempTextControllerValidator;
    conseilTextControllerValidator = _conseilTextControllerValidator;
  }

  @override
  void dispose() {
    titreFocusNode?.dispose();
    titreTextController?.dispose();

    contenueFocusNode?.dispose();
    contenueTextController?.dispose();

    tempFocusNode?.dispose();
    tempTextController?.dispose();

    conseilFocusNode?.dispose();
    conseilTextController?.dispose();
  }
}

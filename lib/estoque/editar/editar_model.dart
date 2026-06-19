import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'editar_widget.dart' show EditarWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditarModel extends FlutterFlowModel<EditarWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Nome widget.
  FocusNode? nomeFocusNode;
  TextEditingController? nomeTextController;
  String? Function(BuildContext, String?)? nomeTextControllerValidator;
  // State field(s) for Quantidade widget.
  FocusNode? quantidadeFocusNode;
  TextEditingController? quantidadeTextController;
  String? Function(BuildContext, String?)? quantidadeTextControllerValidator;
  // State field(s) for Medida widget.
  String? medidaValue;
  FormFieldController<String>? medidaValueController;
  // State field(s) for UltimaCOmpra widget.
  FocusNode? ultimaCOmpraFocusNode1;
  TextEditingController? ultimaCOmpraTextController1;
  String? Function(BuildContext, String?)? ultimaCOmpraTextController1Validator;
  // State field(s) for UltimaCOmpra widget.
  FocusNode? ultimaCOmpraFocusNode2;
  TextEditingController? ultimaCOmpraTextController2;
  String? Function(BuildContext, String?)? ultimaCOmpraTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomeFocusNode?.dispose();
    nomeTextController?.dispose();

    quantidadeFocusNode?.dispose();
    quantidadeTextController?.dispose();

    ultimaCOmpraFocusNode1?.dispose();
    ultimaCOmpraTextController1?.dispose();

    ultimaCOmpraFocusNode2?.dispose();
    ultimaCOmpraTextController2?.dispose();
  }
}

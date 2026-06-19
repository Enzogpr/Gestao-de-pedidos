import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart';
import 'dart:ui';
import '/index.dart';
import 'relatorio_widget.dart' show RelatorioWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart'; // Import necessário

class RelatorioModel extends FlutterFlowModel<RelatorioWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDownMes widget.
  String? dropDownMesValue;
  FormFieldController<String>? dropDownMesValueController;
  // State field(s) for DropDownAno widget.
  int? dropDownAnoValue;
  FormFieldController<int>? dropDownAnoValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
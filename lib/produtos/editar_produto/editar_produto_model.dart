import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_drop_down.dart'; // IMPORT ADICIONADO
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart'; // IMPORT ADICIONADO
import 'dart:ui';
import '/flutter_flow/custom_functions.dart'; // IMPORT ADICIONADO
import '/index.dart';
import 'editar_produto_widget.dart' show EditarProdutoWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditarProdutoModel extends FlutterFlowModel<EditarProdutoWidget> {
  /// Local state fields for this page.

  // --- ADICIONADO ---
  List<ItemReceitaStruct> receitaLocal = [];
  void addToReceitaLocal(ItemReceitaStruct item) => receitaLocal.add(item);
  void removeFromReceitaLocal(ItemReceitaStruct item) => receitaLocal.remove(item);
  void removeAtIndexFromReceitaLocal(int index) => receitaLocal.removeAt(index);
  void insertAtIndexInReceitaLocal(int index, ItemReceitaStruct item) =>
      receitaLocal.insert(index, item);
  void updateReceitaLocalAtIndex(
      int index, Function(ItemReceitaStruct) updateFn) =>
      receitaLocal[index] = updateFn(receitaLocal[index]);
  // --- FIM ADICIONADO ---

  ///  State fields for stateful widgets in this page.

  // State field(s) for Nome widget. (Nome do Produto)
  FocusNode? nomeFocusNode;
  TextEditingController? nomeTextController;
  String? Function(BuildContext, String?)? nomeTextControllerValidator;

  // State field(s) for UltimaCOmpra widget. (Valor de VENDA)
  FocusNode? ultimaCOmpraFocusNode;
  TextEditingController? ultimaCOmpraTextController;
  String? Function(BuildContext, String?)? ultimaCOmpraTextControllerValidator;

  // --- ADICIONADO ---
  // State field(s) for DropDownEstoque widget.
  String? dropDownEstoqueValue;
  FormFieldController<String>? dropDownEstoqueValueController;

  // State field(s) for quantidadeUsada widget.
  FocusNode? quantidadeUsadaFocusNode;
  TextEditingController? quantidadeUsadaTextController;
  String? Function(BuildContext, String?)?
  quantidadeUsadaTextControllerValidator;
  // --- FIM ADICIONADO ---

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomeFocusNode?.dispose();
    nomeTextController?.dispose();

    ultimaCOmpraFocusNode?.dispose();
    ultimaCOmpraTextController?.dispose();

    // --- ADICIONADO ---
    quantidadeUsadaFocusNode?.dispose();
    quantidadeUsadaTextController?.dispose();
    // --- FIM ADICIONADO ---
  }
}
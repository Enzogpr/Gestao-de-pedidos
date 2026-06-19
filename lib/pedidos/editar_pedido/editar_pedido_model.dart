import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_drop_down.dart'; // IMPORT ADICIONADO
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart'; // IMPORT ADICIONADO
import 'dart:ui';
import '/flutter_flow/custom_functions.dart'; // IMPORT ADICIONADO
import '/index.dart';
import 'editar_pedido_widget.dart' show EditarPedidoWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditarPedidoModel extends FlutterFlowModel<EditarPedidoWidget> {
  ///  Local state fields for this page.

  List<ItemPedidoStruct> intenPedido = [];
  void addToIntenPedido(ItemPedidoStruct item) => intenPedido.add(item);
  void removeFromIntenPedido(ItemPedidoStruct item) => intenPedido.remove(item);
  void removeAtIndexFromIntenPedido(int index) => intenPedido.removeAt(index);
  void insertAtIndexInIntenPedido(int index, ItemPedidoStruct item) =>
      intenPedido.insert(index, item);
  void updateIntenPedidoAtIndex(
      int index, Function(ItemPedidoStruct) updateFn) =>
      intenPedido[index] = updateFn(intenPedido[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Nome widget.
  FocusNode? nomeFocusNode1;
  TextEditingController? nomeTextController1;
  String? Function(BuildContext, String?)? nomeTextController1Validator;
  // State field(s) for Nome widget.
  FocusNode? nomeFocusNode2;
  TextEditingController? nomeTextController2;
  String? Function(BuildContext, String?)? nomeTextController2Validator;
  DateTime? datePicked1;
  DateTime? datePicked2;

  // --- CAMPOS MODIFICADOS/ADICIONADOS ---

  // State field(s) for DropDown widget. (PRODUTO)
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;

  // State field(s) for Quantidade widget. (QUANTIDADE DO ITEM)
  FocusNode? quantidadeFocusNode;
  TextEditingController? quantidadeTextController;
  String? Function(BuildContext, String?)? quantidadeTextControllerValidator;

  // O campo "description" (itens) foi REMOVIDO
  // O campo "nome" (total manual) foi REMOVIDO

  // State field(s) for UltimaCOmpra widget. (ADICIONAL)
  FocusNode? ultimaCOmpraFocusNode1;
  TextEditingController? ultimaCOmpraTextController1;
  String? Function(BuildContext, String?)? ultimaCOmpraTextController1Validator;

  // State field(s) for UltimaCOmpra widget. (DESCONTO)
  FocusNode? ultimaCOmpraFocusNode2;
  TextEditingController? ultimaCOmpraTextController2;
  String? Function(BuildContext, String?)? ultimaCOmpraTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomeFocusNode1?.dispose();
    nomeTextController1?.dispose();

    nomeFocusNode2?.dispose();
    nomeTextController2?.dispose();

    // ADICIONADO
    quantidadeFocusNode?.dispose();
    quantidadeTextController?.dispose();

    // REMOVIDO (descriptionFocusNode e nomeFocusNode3)

    ultimaCOmpraFocusNode1?.dispose();
    ultimaCOmpraTextController1?.dispose();

    ultimaCOmpraFocusNode2?.dispose();
    ultimaCOmpraTextController2?.dispose();
  }
}
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'detalhes_pedido_widget.dart' show DetalhesPedidoWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DetalhesPedidoModel extends FlutterFlowModel<DetalhesPedidoWidget> {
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

  // CAMPO "description" (Itens) REMOVIDO
  // CAMPO "Nome" (Total manual) REMOVIDO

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
    nomeFocusNode1?.dispose();
    nomeTextController1?.dispose();

    nomeFocusNode2?.dispose();
    nomeTextController2?.dispose();

    // CAMPOS REMOVIDOS
    // descriptionFocusNode?.dispose();
    // descriptionTextController?.dispose();
    // nomeFocusNode3?.dispose();
    // nomeTextController3?.dispose();

    ultimaCOmpraFocusNode1?.dispose();
    ultimaCOmpraTextController1?.dispose();

    ultimaCOmpraFocusNode2?.dispose();
    ultimaCOmpraTextController2?.dispose();
  }
}
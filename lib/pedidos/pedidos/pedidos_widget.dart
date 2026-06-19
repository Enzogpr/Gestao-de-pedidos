import 'package:flutter/foundation.dart';

import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '../../notification_service.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pedidos_model.dart';
export 'pedidos_model.dart';

class PedidosWidget extends StatefulWidget {
  const PedidosWidget({super.key});

  static String routeName = 'Pedidos';
  static String routePath = '/pedidos';

  @override
  State<PedidosWidget> createState() => _PedidosWidgetState();
}

class _PedidosWidgetState extends State<PedidosWidget> {
  late PedidosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PedidosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF5E9D3),
        drawer: Drawer(
          elevation: 16.0,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              FFButtonWidget(
                onPressed: () async {
                  context.pushNamed(ProdutosWidget.routeName);
                },
                text: 'Button',
                options: FFButtonOptions(
                  height: 40.0,
                  padding:
                  EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).primary,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.interTight(
                      fontWeight: FlutterFlowTheme.of(context)
                          .titleSmall
                          .fontWeight,
                      fontStyle: FlutterFlowTheme.of(context)
                          .titleSmall
                          .fontStyle,
                    ),
                    color: Colors.white,
                    letterSpacing: 0.0,
                    fontWeight:
                    FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                    FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color(0xFFC88A58),
          automaticallyImplyLeading: false,
          title: Text(
            'PEDIDOS',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              font: GoogleFonts.interTight(
                fontWeight:
                FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                fontStyle:
                FlutterFlowTheme.of(context).headlineMedium.fontStyle,
              ),
              color: Colors.white,
              fontSize: 40.0,
              letterSpacing: 0.0,
              fontWeight:
              FlutterFlowTheme.of(context).headlineMedium.fontWeight,
              fontStyle:
              FlutterFlowTheme.of(context).headlineMedium.fontStyle,
            ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(1.0, 1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.pushNamed(CriarPedidoWidget.routeName);

                      FFAppState().Itens = [];
                      safeSetState(() {});
                    },
                    child: Icon(
                      Icons.add_box,
                      color: Color(0xFFF6CD50),
                      size: 50.0,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Builder(
                  builder: (context) {

                    // ---- INÍCIO DA MODIFICAÇÃO ----
                    final pedidos = FFAppState().Pedidos.toList();

                    // Ordena a lista
                    pedidos.sort((a, b) {
                      if (a.dataEntrega == null && b.dataEntrega == null) return 0;
                      if (a.dataEntrega == null) return 1; // Nulos vão para o fim
                      if (b.dataEntrega == null) return -1; // Nulos vão para o fim
                      // Ordena pela data de entrega mais próxima (ascendente)
                      return a.dataEntrega!.compareTo(b.dataEntrega!);
                    });
                    // ---- FIM DA MODIFICAÇÃO ----

                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: List.generate(pedidos.length, (pedidosIndex) {
                        final pedidosItem = pedidos[pedidosIndex]; // Usa a lista ordenada
                        return Align(
                          alignment: AlignmentDirectional(1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 20.0, 10.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  DetalhesPedidoWidget.routeName,
                                  queryParameters: {
                                    'index': serializeParam(
                                      pedidos.indexOf(pedidosItem), // Busca o índice correto na lista original
                                      ParamType.int,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.request_page,
                                    color: Color(0xFFA1662F),
                                    size: 50.0,
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          pedidosItem.nmCliente,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                              FlutterFlowTheme.of(
                                                  context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: Color(0xFFA1662F),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Align(
                                          alignment: AlignmentDirectional(
                                              -10.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, 0.0),
                                                child: Padding(
                                                  padding:
                                                  EdgeInsetsDirectional
                                                      .fromSTEB(0.0, 20.0,
                                                      0.0, 0.0),
                                                  child: Text(
                                                    'Data entrega: ',
                                                    style:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .inter(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color: Color(
                                                          0xFFA1662F),
                                                      letterSpacing:
                                                      0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, 0.0),
                                                child: Padding(
                                                  padding:
                                                  EdgeInsetsDirectional
                                                      .fromSTEB(0.0, 20.0,
                                                      0.0, 0.0),
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      dateTimeFormat(
                                                          "d/M/y",
                                                          pedidosItem
                                                              .dataEntrega),
                                                      'Sem data', // Mostra 'Sem data' se for nulo
                                                    ),
                                                    style:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .inter(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color: Color(
                                                          0xFFA1662F),
                                                      fontSize: 15.0,
                                                      letterSpacing:
                                                      0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    child: Align(
                                      alignment:
                                      AlignmentDirectional(1.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Align(
                                            alignment: AlignmentDirectional(
                                                1.0, 0.0),
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                              Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  EditarPedidoWidget.routeName,
                                                  queryParameters: {
                                                    'index': serializeParam(
                                                      FFAppState().Pedidos.indexOf(pedidosItem), // Pega o índice correto
                                                      ParamType.int,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: Icon(
                                                Icons.mode_edit_sharp,
                                                color: Color(0xFFC88A58),
                                                size: 30.0,
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment: AlignmentDirectional(
                                                1.0, 0.0),
                                            child: InkWell(
                                              // ...
                                              onTap: () async {
                                                // --- 1. PEGA O ÍNDICE CORRETO ---
                                                final indexParaExcluir = FFAppState().Pedidos.indexOf(pedidosItem);
                                                if (indexParaExcluir == -1) return; // Segurança

                                                // --- 2. CANCELA A NOTIFICAÇÃO ---
                                                if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
                                                  await NotificationService().cancelDeliveryNotifications(pedidosItem);
                                                }

                                                // --- 3. REMOVE O PEDIDO ---
                                                FFAppState()
                                                    .removeAtIndexFromPedidos(
                                                    indexParaExcluir);
                                                safeSetState(() {});
                                              },
                                              child: Icon(
                                                Icons.restore_from_trash,
                                                color: Color(0xFFC88A58),
                                                size: 30.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';
import 'relatorio_model.dart';
export 'relatorio_model.dart';

class RelatorioWidget extends StatefulWidget {
  const RelatorioWidget({super.key});

  static String routeName = 'Relatorio';
  static String routePath = '/relatorio';

  @override
  State<RelatorioWidget> createState() => _RelatorioWidgetState();
}

class _RelatorioWidgetState extends State<RelatorioWidget> {
  late RelatorioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RelatorioModel());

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

    // --- LÓGICA DE FILTRO E CÁLCULO ---
    final allPedidosConcluidos = FFAppState().PedidosConcluidos;
    final allProdutos = FFAppState().Produtos;

    // Listas para os dropdowns
    final listMeses = [
      'Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
      'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'
    ];
    // Gera anos dinamicamente (ano atual + 4 anos passados)
    final int anoAtual = DateTime.now().year;
    final listAnos = List.generate(5, (index) => anoAtual - index);

    // Valores selecionados
    final mesSelecionado = _model.dropDownMesValue;
    final anoSelecionado = _model.dropDownAnoValue;

    // Filtra a lista de pedidos
    final pedidosFiltrados = allPedidosConcluidos.where((pedido) {
      // Se nenhum filtro estiver aplicado, mostra tudo
      if (mesSelecionado == null || anoSelecionado == null) {
        return true;
      }
      if (pedido.dataEntrega == null) {
        return false; // Pedidos sem data não podem ser filtrados
      }

      // Converte o nome do mês (ex: 'Jan') para o número do mês (1)
      final intMes = listMeses.indexOf(mesSelecionado) + 1;

      return pedido.dataEntrega!.month == intMes &&
          pedido.dataEntrega!.year == anoSelecionado;
    }).toList();

    // Calcula os totais usando as Funções Customizadas
    final totalGanhos = getGanhoTotal(pedidosFiltrados);
    final totalGastos = getGastoTotal(pedidosFiltrados, allProdutos);
    final totalLucro = totalGanhos - totalGastos;
    // --- FIM DA LÓGICA ---


    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF5E9D3),
        appBar: AppBar(
          backgroundColor: Color(0xFFC88A58),
          automaticallyImplyLeading: false,
          title: Text(
            'RELATÓRIO',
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
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // --- SEÇÃO DE FILTROS ---
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: FlutterFlowDropDown<String>(
                        controller: _model.dropDownMesValueController ??=
                            FormFieldController<String>(null),
                        options: listMeses,
                        onChanged: (val) =>
                            safeSetState(() => _model.dropDownMesValue = val),
                        width: 150.0,
                        height: 50.0,
                        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          ),
                          color: Color(0xFFA1662F),
                          letterSpacing: 0.0,
                        ),
                        hintText: 'Mês',
                        fillColor: Colors.white,
                        elevation: 2.0,
                        borderColor: Color(0xFFC88A58),
                        borderWidth: 1.0,
                        borderRadius: 8.0,
                        margin: EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                        hidesUnderline: true,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: FlutterFlowDropDown<int>(
                        controller: _model.dropDownAnoValueController ??=
                            FormFieldController<int>(null),
                        options: listAnos,
                        onChanged: (val) =>
                            safeSetState(() => _model.dropDownAnoValue = val),
                        width: 150.0,
                        height: 50.0,
                        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          ),
                          color: Color(0xFFA1662F),
                          letterSpacing: 0.0,
                        ),
                        hintText: 'Ano',
                        fillColor: Colors.white,
                        elevation: 2.0,
                        borderColor: Color(0xFFC88A58),
                        borderWidth: 1.0,
                        borderRadius: 8.0,
                        margin: EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                        hidesUnderline: true,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                      child: InkWell(
                        onTap: () {
                          safeSetState(() {
                            _model.dropDownMesValue = null;
                            _model.dropDownAnoValue = null;
                            _model.dropDownMesValueController?.value = null;
                            _model.dropDownAnoValueController?.value = null;
                          });
                        },
                        child: Icon(
                          Icons.clear,
                          color: Color(0xFFC88A58),
                          size: 30.0,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // --- SEÇÃO DE TOTAIS ---
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFFEBE1D2),
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: Color(0xFFC88A58),
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        _buildTotalRow(context, 'Ganhos:', totalGanhos, FlutterFlowTheme.of(context).success),
                        _buildTotalRow(context, 'Gastos:', totalGastos, FlutterFlowTheme.of(context).error),
                        Divider(thickness: 1, color: Color(0xFFC88A58)),
                        _buildTotalRow(context, 'Lucro:', totalLucro, Color(0xFFA1662F), isBold: true),
                      ],
                    ),
                  ),
                ),
              ),
              // --- SEÇÃO LISTA DE PEDIDOS ---
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      if (pedidosFiltrados.isEmpty) {
                        return Center(
                          child: Text(
                            'Nenhum pedido concluído encontrado para este período.',
                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(fontWeight: FontWeight.normal),
                              color: Color(0xFFA1662F),
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: pedidosFiltrados.length,
                        itemBuilder: (context, pedidosIndex) {
                          final pedidoItem = pedidosFiltrados[pedidosIndex];
                          return Card(
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            color: Colors.white,
                            elevation: 2.0,
                            margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: ListTile(
                              title: Text(
                                pedidoItem.nmCliente,
                                style: FlutterFlowTheme.of(context).titleLarge.override(
                                  font: GoogleFonts.inter(fontWeight: FontWeight.bold),
                                  color: Color(0xFFA1662F),
                                  fontSize: 18.0,
                                ),
                              ),
                              subtitle: Text(
                                'Data: ${dateTimeFormat("d/M/y", pedidoItem.dataEntrega)}',
                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(fontWeight: FontWeight.normal),
                                  color: Color(0xFFA1662F),
                                ),
                              ),
                              trailing: Text(
                                formatNumber(
                                  pedidoItem.total,
                                  formatType: FormatType.custom,
                                  currency: 'R\$ ',
                                  format: '#,##0.00',
                                  locale: 'pt_BR',
                                ),
                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                  font: GoogleFonts.inter(fontWeight: FontWeight.bold),
                                  color: FlutterFlowTheme.of(context).success,
                                  fontSize: 16.0,
                                ),
                              ),
                              dense: false,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPER PARA MOSTRAR TOTAIS ---
  Widget _buildTotalRow(BuildContext context, String label, double value, Color valueColor, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
              font: GoogleFonts.inter(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
              color: Color(0xFFA1662F),
              fontSize: 18.0,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            formatNumber(
              value,
              formatType: FormatType.custom,
              currency: 'R\$ ',
              format: '#,##0.00',
              locale: 'pt_BR',
            ),
            style: FlutterFlowTheme.of(context).bodyLarge.override(
              font: GoogleFonts.inter(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
              color: valueColor,
              fontSize: 18.0,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosStruct extends BaseStruct {
  PedidosStruct({
    String? nmCliente,
    String? telefone,
    double? total,
    bool? concluido,
    DateTime? dataEntrega,
    double? adicional,
    double? desconto,
    List<ItemPedidoStruct>? itens,
    DateTime? dataRecebido,
  })  : _nmCliente = nmCliente,
        _telefone = telefone,
        _total = total,
        _concluido = concluido,
        _dataEntrega = dataEntrega,
        _adicional = adicional,
        _desconto = desconto,
        _itens = itens,
        _dataRecebido = dataRecebido;

  // "NmCliente" field.
  String? _nmCliente;
  String get nmCliente => _nmCliente ?? '';
  set nmCliente(String? val) => _nmCliente = val;
  bool hasNmCliente() => _nmCliente != null;

  // "Telefone" field.
  String? _telefone;
  String get telefone => _telefone ?? '';
  set telefone(String? val) => _telefone = val;
  bool hasTelefone() => _telefone != null;

  // "Total" field.
  double? _total;
  double get total => _total ?? 0.0;
  set total(double? val) => _total = val;
  void incrementTotal(double amount) => total = total + amount;
  bool hasTotal() => _total != null;

  // "Concluido" field.
  bool? _concluido;
  bool get concluido => _concluido ?? false;
  set concluido(bool? val) => _concluido = val;
  bool hasConcluido() => _concluido != null;

  // "DataEntrega" field.
  DateTime? _dataEntrega;
  DateTime? get dataEntrega => _dataEntrega;
  set dataEntrega(DateTime? val) => _dataEntrega = val;
  bool hasDataEntrega() => _dataEntrega != null;

  // "Adicional" field.
  double? _adicional;
  double get adicional => _adicional ?? 0.0;
  set adicional(double? val) => _adicional = val;
  void incrementAdicional(double amount) => adicional = adicional + amount;
  bool hasAdicional() => _adicional != null;

  // "Desconto" field.
  double? _desconto;
  double get desconto => _desconto ?? 0.0;
  set desconto(double? val) => _desconto = val;
  void incrementDesconto(double amount) => desconto = desconto + amount;
  bool hasDesconto() => _desconto != null;

  // "Itens" field.
  List<ItemPedidoStruct>? _itens;
  List<ItemPedidoStruct> get itens => _itens ?? const [];
  set itens(List<ItemPedidoStruct>? val) => _itens = val;
  void updateItens(Function(List<ItemPedidoStruct>) updateFn) {
    updateFn(_itens ??= []);
  }

  bool hasItens() => _itens != null;

  // "Data_Recebido" field.
  DateTime? _dataRecebido;
  DateTime? get dataRecebido => _dataRecebido;
  set dataRecebido(DateTime? val) => _dataRecebido = val;
  bool hasDataRecebido() => _dataRecebido != null;

  static PedidosStruct fromMap(Map<String, dynamic> data) => PedidosStruct(
    nmCliente: data['NmCliente'] as String?,
    telefone: data['Telefone'] as String?,
    total: castToType<double>(data['Total']),
    concluido: data['Concluido'] as bool?,
    dataEntrega: data['DataEntrega'] as DateTime?,
    adicional: castToType<double>(data['Adicional']),
    desconto: castToType<double>(data['Desconto']),
    itens: getStructList(
      data['Itens'],
      ItemPedidoStruct.fromMap,
    ),
    dataRecebido: data['Data_Recebido'] as DateTime?,
  );

  static PedidosStruct? maybeFromMap(dynamic data) =>
      data is Map ? PedidosStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
    'NmCliente': _nmCliente,
    'Telefone': _telefone,
    'Total': _total,
    'Concluido': _concluido,
    'DataEntrega': _dataEntrega,
    'Adicional': _adicional,
    'Desconto': _desconto,
    'Itens': _itens?.map((e) => e.toMap()).toList(),
    'Data_Recebido': _dataRecebido,
  }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
    'NmCliente': serializeParam(
      _nmCliente,
      ParamType.String,
    ),
    'Telefone': serializeParam(
      _telefone,
      ParamType.String,
    ),
    'Total': serializeParam(
      _total,
      ParamType.double,
    ),
    'Concluido': serializeParam(
      _concluido,
      ParamType.bool,
    ),
    'DataEntrega': serializeParam(
      _dataEntrega,
      ParamType.DateTime,
    ),
    'Adicional': serializeParam(
      _adicional,
      ParamType.double,
    ),
    'Desconto': serializeParam(
      _desconto,
      ParamType.double,
    ),
    'Itens': serializeParam(
      _itens,
      ParamType.DataStruct,
      isList: true, // <-- CORRIGIDO AQUI
    ),
    'Data_Recebido': serializeParam(
      _dataRecebido,
      ParamType.DateTime,
    ),
  }.withoutNulls;

  static PedidosStruct fromSerializableMap(Map<String, dynamic> data) =>
      PedidosStruct(
        nmCliente: deserializeParam(
          data['NmCliente'],
          ParamType.String,
          false,
        ),
        telefone: deserializeParam(
          data['Telefone'],
          ParamType.String,
          false,
        ),
        total: deserializeParam(
          data['Total'],
          ParamType.double,
          false,
        ),
        concluido: deserializeParam(
          data['Concluido'],
          ParamType.bool,
          false,
        ),
        dataEntrega: deserializeParam(
          data['DataEntrega'],
          ParamType.DateTime,
          false,
        ),
        adicional: deserializeParam(
          data['Adicional'],
          ParamType.double,
          false,
        ),
        desconto: deserializeParam(
          data['Desconto'],
          ParamType.double,
          false,
        ),
        itens: deserializeParam<ItemPedidoStruct>(
          data['Itens'],
          ParamType.DataStruct,
          true,
          structBuilder: ItemPedidoStruct.fromSerializableMap,
        ),
        dataRecebido: deserializeParam(
          data['Data_Recebido'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'PedidosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PedidosStruct &&
        nmCliente == other.nmCliente &&
        telefone == other.telefone &&
        total == other.total &&
        concluido == other.concluido &&
        dataEntrega == other.dataEntrega &&
        adicional == other.adicional &&
        desconto == other.desconto &&
        listEquality.equals(itens, other.itens) &&
        dataRecebido == other.dataRecebido;
  }

  @override
  int get hashCode => const ListEquality().hash([
    nmCliente,
    telefone,
    total,
    concluido,
    dataEntrega,
    adicional,
    desconto,
    itens,
    dataRecebido
  ]);
}

PedidosStruct createPedidosStruct({
  String? nmCliente,
  String? telefone,
  double? total,
  bool? concluido,
  DateTime? dataEntrega,
  double? adicional,
  double? desconto,
  List<ItemPedidoStruct>? itens,
  DateTime? dataRecebido,
}) =>
    PedidosStruct(
      nmCliente: nmCliente,
      telefone: telefone,
      total: total,
      concluido: concluido,
      dataEntrega: dataEntrega,
      adicional: adicional,
      desconto: desconto,
      itens: itens,
      dataRecebido: dataRecebido,
    );
// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemReceitaStruct extends BaseStruct {
  ItemReceitaStruct({
    String? nomeEstoque,
    double? quantidadeUsada,
    double? custoItem,
  })  : _nomeEstoque = nomeEstoque,
        _quantidadeUsada = quantidadeUsada,
        _custoItem = custoItem;

  // "nomeEstoque" field.
  String? _nomeEstoque;
  String get nomeEstoque => _nomeEstoque ?? '';
  set nomeEstoque(String? val) => _nomeEstoque = val;
  bool hasNomeEstoque() => _nomeEstoque != null;

  // "quantidadeUsada" field.
  double? _quantidadeUsada;
  double get quantidadeUsada => _quantidadeUsada ?? 0.0;
  set quantidadeUsada(double? val) => _quantidadeUsada = val;
  void incrementQuantidadeUsada(double amount) =>
      quantidadeUsada = quantidadeUsada + amount;
  bool hasQuantidadeUsada() => _quantidadeUsada != null;

  // "custoItem" field.
  double? _custoItem;
  double get custoItem => _custoItem ?? 0.0;
  set custoItem(double? val) => _custoItem = val;
  void incrementCustoItem(double amount) => custoItem = custoItem + amount;
  bool hasCustoItem() => _custoItem != null;

  static ItemReceitaStruct fromMap(Map<String, dynamic> data) =>
      ItemReceitaStruct(
        nomeEstoque: data['nomeEstoque'] as String?,
        quantidadeUsada: castToType<double>(data['quantidadeUsada']),
        custoItem: castToType<double>(data['custoItem']),
      );

  static ItemReceitaStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemReceitaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
    'nomeEstoque': _nomeEstoque,
    'quantidadeUsada': _quantidadeUsada,
    'custoItem': _custoItem,
  }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
    'nomeEstoque': serializeParam(
      _nomeEstoque,
      ParamType.String,
    ),
    'quantidadeUsada': serializeParam(
      _quantidadeUsada,
      ParamType.double,
    ),
    'custoItem': serializeParam(
      _custoItem,
      ParamType.double,
    ),
  }.withoutNulls;

  static ItemReceitaStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemReceitaStruct(
        nomeEstoque: deserializeParam(
          data['nomeEstoque'],
          ParamType.String,
          false,
        ),
        quantidadeUsada: deserializeParam(
          data['quantidadeUsada'],
          ParamType.double,
          false,
        ),
        custoItem: deserializeParam(
          data['custoItem'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'ItemReceitaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemReceitaStruct &&
        nomeEstoque == other.nomeEstoque &&
        quantidadeUsada == other.quantidadeUsada &&
        custoItem == other.custoItem;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([nomeEstoque, quantidadeUsada, custoItem]);
}

ItemReceitaStruct createItemReceitaStruct({
  String? nomeEstoque,
  double? quantidadeUsada,
  double? custoItem,
}) =>
    ItemReceitaStruct(
      nomeEstoque: nomeEstoque,
      quantidadeUsada: quantidadeUsada,
      custoItem: custoItem,
    );
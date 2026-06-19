// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemPedidoStruct extends BaseStruct {
  ItemPedidoStruct({
    String? nome,
    int? quantidade,
    double? preco,
  })  : _nome = nome,
        _quantidade = quantidade,
        _preco = preco;

  // "Nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "Quantidade" field.
  int? _quantidade;
  int get quantidade => _quantidade ?? 0;
  set quantidade(int? val) => _quantidade = val;

  void incrementQuantidade(int amount) => quantidade = quantidade + amount;

  bool hasQuantidade() => _quantidade != null;

  // "Preco" field.
  double? _preco;
  double get preco => _preco ?? 0.0;
  set preco(double? val) => _preco = val;

  void incrementPreco(double amount) => preco = preco + amount;

  bool hasPreco() => _preco != null;

  static ItemPedidoStruct fromMap(Map<String, dynamic> data) =>
      ItemPedidoStruct(
        nome: data['Nome'] as String?,
        quantidade: castToType<int>(data['Quantidade']),
        preco: castToType<double>(data['Preco']),
      );

  static ItemPedidoStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemPedidoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Nome': _nome,
        'Quantidade': _quantidade,
        'Preco': _preco,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'Quantidade': serializeParam(
          _quantidade,
          ParamType.int,
        ),
        'Preco': serializeParam(
          _preco,
          ParamType.double,
        ),
      }.withoutNulls;

  static ItemPedidoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemPedidoStruct(
        nome: deserializeParam(
          data['Nome'],
          ParamType.String,
          false,
        ),
        quantidade: deserializeParam(
          data['Quantidade'],
          ParamType.int,
          false,
        ),
        preco: deserializeParam(
          data['Preco'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'ItemPedidoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemPedidoStruct &&
        nome == other.nome &&
        quantidade == other.quantidade &&
        preco == other.preco;
  }

  @override
  int get hashCode => const ListEquality().hash([nome, quantidade, preco]);
}

ItemPedidoStruct createItemPedidoStruct({
  String? nome,
  int? quantidade,
  double? preco,
}) =>
    ItemPedidoStruct(
      nome: nome,
      quantidade: quantidade,
      preco: preco,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProdutosStruct extends BaseStruct {
  ProdutosStruct({
    String? nome,
    double? valor,
    List<ItemReceitaStruct>? receita, // <-- ADICIONADO
    double? valorCusto, // <-- ADICIONADO
  })  : _nome = nome,
        _valor = valor,
        _receita = receita, // <-- ADICIONADO
        _valorCusto = valorCusto; // <-- ADICIONADO

  // "Nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;
  bool hasNome() => _nome != null;

  // "Valor" field.
  double? _valor;
  double get valor => _valor ?? 0.0;
  set valor(double? val) => _valor = val;
  void incrementValor(double amount) => valor = valor + amount;
  bool hasValor() => _valor != null;

  // "receita" field.
  List<ItemReceitaStruct>? _receita; // <-- ADICIONADO
  List<ItemReceitaStruct> get receita => _receita ?? const [];
  set receita(List<ItemReceitaStruct>? val) => _receita = val;
  void updateReceita(Function(List<ItemReceitaStruct>) updateFn) {
    updateFn(_receita ??= []);
  }
  bool hasReceita() => _receita != null;

  // "valorCusto" field.
  double? _valorCusto; // <-- ADICIONADO
  double get valorCusto => _valorCusto ?? 0.0;
  set valorCusto(double? val) => _valorCusto = val;
  void incrementValorCusto(double amount) => valorCusto = valorCusto + amount;
  bool hasValorCusto() => _valorCusto != null;

  static ProdutosStruct fromMap(Map<String, dynamic> data) => ProdutosStruct(
    nome: data['Nome'] as String?,
    valor: castToType<double>(data['Valor']),
    receita: getStructList( // <-- ADICIONADO
      data['receita'],
      ItemReceitaStruct.fromMap,
    ),
    valorCusto: castToType<double>(data['valorCusto']), // <-- ADICIONADO
  );

  static ProdutosStruct? maybeFromMap(dynamic data) =>
      data is Map ? ProdutosStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
    'Nome': _nome,
    'Valor': _valor,
    'receita': _receita?.map((e) => e.toMap()).toList(), // <-- ADICIONADO
    'valorCusto': _valorCusto, // <-- ADICIONADO
  }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
    'Nome': serializeParam(
      _nome,
      ParamType.String,
    ),
    'Valor': serializeParam(
      _valor,
      ParamType.double,
    ),
    'receita': serializeParam( // <-- ADICIONADO
      _receita,
      ParamType.DataStruct,
      isList: true,
    ),
    'valorCusto': serializeParam( // <-- ADICIONADO
      _valorCusto,
      ParamType.double,
    ),
  }.withoutNulls;

  static ProdutosStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProdutosStruct(
        nome: deserializeParam(
          data['Nome'],
          ParamType.String,
          false,
        ),
        valor: deserializeParam(
          data['Valor'],
          ParamType.double,
          false,
        ),
        receita: deserializeParam<ItemReceitaStruct>( // <-- ADICIONADO
          data['receita'],
          ParamType.DataStruct,
          true,
          structBuilder: ItemReceitaStruct.fromSerializableMap,
        ),
        valorCusto: deserializeParam( // <-- ADICIONADO
          data['valorCusto'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'ProdutosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ProdutosStruct &&
        nome == other.nome &&
        valor == other.valor &&
        listEquality.equals(receita, other.receita) && // <-- ADICIONADO
        valorCusto == other.valorCusto; // <-- ADICIONADO
  }

  @override
  int get hashCode =>
      const ListEquality().hash([nome, valor, receita, valorCusto]); // <-- MODIFICADO
}

ProdutosStruct createProdutosStruct({
  String? nome,
  double? valor,
  List<ItemReceitaStruct>? receita, // <-- ADICIONADO
  double? valorCusto, // <-- ADICIONADO
}) =>
    ProdutosStruct(
      nome: nome,
      valor: valor,
      receita: receita, // <-- ADICIONADO
      valorCusto: valorCusto, // <-- ADICIONADO
    );
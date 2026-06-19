// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EstoqueStruct extends BaseStruct {
  EstoqueStruct({
    String? nome,
    double? quantidade,
    double? ultValor,
    String? tipo,
    double? qtdCompraa,
  })  : _nome = nome,
        _quantidade = quantidade,
        _ultValor = ultValor,
        _tipo = tipo,
        _qtdCompraa = qtdCompraa;

  // "Nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "Quantidade" field.
  double? _quantidade;
  double get quantidade => _quantidade ?? 0.0;
  set quantidade(double? val) => _quantidade = val;

  void incrementQuantidade(double amount) => quantidade = quantidade + amount;

  bool hasQuantidade() => _quantidade != null;

  // "UltValor" field.
  double? _ultValor;
  double get ultValor => _ultValor ?? 0.0;
  set ultValor(double? val) => _ultValor = val;

  void incrementUltValor(double amount) => ultValor = ultValor + amount;

  bool hasUltValor() => _ultValor != null;

  // "Tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "QtdCompraa" field.
  double? _qtdCompraa;
  double get qtdCompraa => _qtdCompraa ?? 0.0;
  set qtdCompraa(double? val) => _qtdCompraa = val;

  void incrementQtdCompraa(double amount) => qtdCompraa = qtdCompraa + amount;

  bool hasQtdCompraa() => _qtdCompraa != null;

  static EstoqueStruct fromMap(Map<String, dynamic> data) => EstoqueStruct(
        nome: data['Nome'] as String?,
        quantidade: castToType<double>(data['Quantidade']),
        ultValor: castToType<double>(data['UltValor']),
        tipo: data['Tipo'] as String?,
        qtdCompraa: castToType<double>(data['QtdCompraa']),
      );

  static EstoqueStruct? maybeFromMap(dynamic data) =>
      data is Map ? EstoqueStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Nome': _nome,
        'Quantidade': _quantidade,
        'UltValor': _ultValor,
        'Tipo': _tipo,
        'QtdCompraa': _qtdCompraa,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'Quantidade': serializeParam(
          _quantidade,
          ParamType.double,
        ),
        'UltValor': serializeParam(
          _ultValor,
          ParamType.double,
        ),
        'Tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'QtdCompraa': serializeParam(
          _qtdCompraa,
          ParamType.double,
        ),
      }.withoutNulls;

  static EstoqueStruct fromSerializableMap(Map<String, dynamic> data) =>
      EstoqueStruct(
        nome: deserializeParam(
          data['Nome'],
          ParamType.String,
          false,
        ),
        quantidade: deserializeParam(
          data['Quantidade'],
          ParamType.double,
          false,
        ),
        ultValor: deserializeParam(
          data['UltValor'],
          ParamType.double,
          false,
        ),
        tipo: deserializeParam(
          data['Tipo'],
          ParamType.String,
          false,
        ),
        qtdCompraa: deserializeParam(
          data['QtdCompraa'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'EstoqueStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EstoqueStruct &&
        nome == other.nome &&
        quantidade == other.quantidade &&
        ultValor == other.ultValor &&
        tipo == other.tipo &&
        qtdCompraa == other.qtdCompraa;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([nome, quantidade, ultValor, tipo, qtdCompraa]);
}

EstoqueStruct createEstoqueStruct({
  String? nome,
  double? quantidade,
  double? ultValor,
  String? tipo,
  double? qtdCompraa,
}) =>
    EstoqueStruct(
      nome: nome,
      quantidade: quantidade,
      ultValor: ultValor,
      tipo: tipo,
      qtdCompraa: qtdCompraa,
    );

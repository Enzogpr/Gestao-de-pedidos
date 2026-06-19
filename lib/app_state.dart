import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert'; // Import necessário para jsonEncode/Decode

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  late SharedPreferences _prefs; // Adicionado para persistência

  Future initializePersistedState() async {
    // Carrega o SharedPreferences
    _prefs = await SharedPreferences.getInstance();

    // --- CARREGAR ESTADO SALVO ---

    // Carregar Estoque
    try {
      final estoqueJson = _prefs.getString('FF_Estoque');
      if (estoqueJson != null) {
        final List<dynamic> decoded = jsonDecode(estoqueJson);
        _Estoque = decoded
            .map((e) => EstoqueStruct.fromSerializableMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      print('Erro ao carregar Estoque: $e');
      _Estoque = [];
    }

    // Carregar Produtos
    try {
      final produtosJson = _prefs.getString('FF_Produtos');
      if (produtosJson != null) {
        final List<dynamic> decoded = jsonDecode(produtosJson);
        _Produtos = decoded
            .map((e) => ProdutosStruct.fromSerializableMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      print('Erro ao carregar Produtos: $e');
      _Produtos = [];
    }

    // Carregar Pedidos
    try {
      final pedidosJson = _prefs.getString('FF_Pedidos');
      if (pedidosJson != null) {
        final List<dynamic> decoded = jsonDecode(pedidosJson);
        _Pedidos = decoded
            .map((e) => PedidosStruct.fromSerializableMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      print('Erro ao carregar Pedidos: $e');
      _Pedidos = [];
    }

    // Carregar PedidosConcluidos
    try {
      final concluidosJson = _prefs.getString('FF_PedidosConcluidos');
      if (concluidosJson != null) {
        final List<dynamic> decoded = jsonDecode(concluidosJson);
        _PedidosConcluidos = decoded
            .map((e) => PedidosConcluidosStruct.fromSerializableMap(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      print('Erro ao carregar PedidosConcluidos: $e');
      _PedidosConcluidos = [];
    }

    // Não precisamos carregar 'Itens', pois é um estado temporário
    _Itens = [];
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  // --- FUNÇÕES DE PERSISTÊNCIA ---

  Future<void> _saveEstoqueToPrefs() async {
    await _prefs.setString('FF_Estoque', jsonEncode(_Estoque.map((e) => e.toSerializableMap()).toList()));
  }

  Future<void> _saveProdutosToPrefs() async {
    await _prefs.setString('FF_Produtos', jsonEncode(_Produtos.map((e) => e.toSerializableMap()).toList()));
  }

  Future<void> _savePedidosToPrefs() async {
    await _prefs.setString('FF_Pedidos', jsonEncode(_Pedidos.map((e) => e.toSerializableMap()).toList()));
  }

  Future<void> _savePedidosConcluidosToPrefs() async {
    await _prefs.setString('FF_PedidosConcluidos', jsonEncode(_PedidosConcluidos.map((e) => e.toSerializableMap()).toList()));
  }

  // --- ESTOQUE (com persistência) ---
  List<EstoqueStruct> _Estoque = [];
  List<EstoqueStruct> get Estoque => _Estoque;
  set Estoque(List<EstoqueStruct> value) {
    _Estoque = value;
    _saveEstoqueToPrefs(); // Salva
  }

  void addToEstoque(EstoqueStruct value) {
    Estoque.add(value);
    _saveEstoqueToPrefs(); // Salva
  }

  void removeFromEstoque(EstoqueStruct value) {
    Estoque.remove(value);
    _saveEstoqueToPrefs(); // Salva
  }

  void removeAtIndexFromEstoque(int index) {
    Estoque.removeAt(index);
    _saveEstoqueToPrefs(); // Salva
  }

  void updateEstoqueAtIndex(
      int index,
      EstoqueStruct Function(EstoqueStruct) updateFn,
      ) {
    Estoque[index] = updateFn(_Estoque[index]);
    _saveEstoqueToPrefs(); // Salva
  }

  void insertAtIndexInEstoque(int index, EstoqueStruct value) {
    Estoque.insert(index, value);
    _saveEstoqueToPrefs(); // Salva
  }

  // --- PRODUTOS (com persistência) ---
  List<ProdutosStruct> _Produtos = [];
  List<ProdutosStruct> get Produtos => _Produtos;
  set Produtos(List<ProdutosStruct> value) {
    _Produtos = value;
    _saveProdutosToPrefs(); // Salva
  }

  void addToProdutos(ProdutosStruct value) {
    Produtos.add(value);
    _saveProdutosToPrefs(); // Salva
  }

  void removeFromProdutos(ProdutosStruct value) {
    Produtos.remove(value);
    _saveProdutosToPrefs(); // Salva
  }

  void removeAtIndexFromProdutos(int index) {
    Produtos.removeAt(index);
    _saveProdutosToPrefs(); // Salva
  }

  void updateProdutosAtIndex(
      int index,
      ProdutosStruct Function(ProdutosStruct) updateFn,
      ) {
    Produtos[index] = updateFn(_Produtos[index]);
    _saveProdutosToPrefs(); // Salva
  }

  void insertAtIndexInProdutos(int index, ProdutosStruct value) {
    Produtos.insert(index, value);
    _saveProdutosToPrefs(); // Salva
  }

  // --- PEDIDOS (com persistência) ---
  List<PedidosStruct> _Pedidos = [];
  List<PedidosStruct> get Pedidos => _Pedidos;
  set Pedidos(List<PedidosStruct> value) {
    _Pedidos = value;
    _savePedidosToPrefs(); // Salva
  }

  void addToPedidos(PedidosStruct value) {
    Pedidos.add(value);
    _savePedidosToPrefs(); // Salva
  }

  void removeFromPedidos(PedidosStruct value) {
    Pedidos.remove(value);
    _savePedidosToPrefs(); // Salva
  }

  void removeAtIndexFromPedidos(int index) {
    Pedidos.removeAt(index);
    _savePedidosToPrefs(); // Salva
  }

  void updatePedidosAtIndex(
      int index,
      PedidosStruct Function(PedidosStruct) updateFn,
      ) {
    Pedidos[index] = updateFn(_Pedidos[index]);
    _savePedidosToPrefs(); // Salva
  }

  void insertAtIndexInPedidos(int index, PedidosStruct value) {
    Pedidos.insert(index, value);
    _savePedidosToPrefs(); // Salva
  }

  // --- ITENS (estado temporário, sem persistência) ---
  List<ItemPedidoStruct> _Itens = [];
  List<ItemPedidoStruct> get Itens => _Itens;
  set Itens(List<ItemPedidoStruct> value) {
    _Itens = value;
  }
  void addToItens(ItemPedidoStruct value) {
    Itens.add(value);
  }
  void removeFromItens(ItemPedidoStruct value) {
    Itens.remove(value);
  }
  void removeAtIndexFromItens(int index) {
    Itens.removeAt(index);
  }
  void updateItensAtIndex(
      int index,
      ItemPedidoStruct Function(ItemPedidoStruct) updateFn,
      ) {
    Itens[index] = updateFn(_Itens[index]);
  }
  void insertAtIndexInItens(int index, ItemPedidoStruct value) {
    Itens.insert(index, value);
  }

  // --- PEDIDOS CONCLUÍDOS (com persistência) ---
  List<PedidosConcluidosStruct> _PedidosConcluidos = [];
  List<PedidosConcluidosStruct> get PedidosConcluidos => _PedidosConcluidos;
  set PedidosConcluidos(List<PedidosConcluidosStruct> value) {
    _PedidosConcluidos = value;
    _savePedidosConcluidosToPrefs(); // Salva
  }

  void addToPedidosConcluidos(PedidosConcluidosStruct value) {
    PedidosConcluidos.add(value);
    _savePedidosConcluidosToPrefs(); // Salva
  }

  void removeFromPedidosConcluidos(PedidosConcluidosStruct value) {
    PedidosConcluidos.remove(value);
    _savePedidosConcluidosToPrefs(); // Salva
  }

  void removeAtIndexFromPedidosConcluidos(int index) {
    PedidosConcluidos.removeAt(index);
    _savePedidosConcluidosToPrefs(); // Salva
  }

  void updatePedidosConcluidosAtIndex(
      int index,
      PedidosConcluidosStruct Function(PedidosConcluidosStruct) updateFn,
      ) {
    PedidosConcluidos[index] = updateFn(_PedidosConcluidos[index]);
    _savePedidosConcluidosToPrefs(); // Salva
  }

  void insertAtIndexInPedidosConcluidos(
      int index, PedidosConcluidosStruct value) {
    PedidosConcluidos.insert(index, value);
    _savePedidosConcluidosToPrefs(); // Salva
  }
}
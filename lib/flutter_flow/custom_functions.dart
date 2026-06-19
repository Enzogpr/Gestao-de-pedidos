import 'dart:convert';
import 'dart:math' as math;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';

double? getPrecoDoProduto(
  List<ProdutosStruct> listaCompletaProdutos,
  String nomeDoProduto,
) {
  for (var produto in listaCompletaProdutos) {
    if (produto.nome == nomeDoProduto) {
      // Se encontrar, retorna o valor do produto.
      return produto.valor;
    }
  }
}

// ... (mantenha a função getPrecoDoProduto) ...

double? getValorUnitarioEstoque(EstoqueStruct itemEstoque) {
  // Esta função calcula o custo por unidade (Kg, g, Unidade, etc.)
  // com base no último valor de compra e na quantidade comprada.

  if (itemEstoque.ultValor == 0.0 || itemEstoque.qtdCompraa == 0.0) {
    // Se não houver dados de compra, não há custo.
    return 0.0;
  }

  // Retorna (Valor Pago / Quantidade Comprada)
  // Ex: R$ 10,00 / 5 Kg = R$ 2,00 por Kg
  // Ex: R$ 15,00 / 30 Ovos = R$ 0,50 por Ovo
  return itemEstoque.ultValor / itemEstoque.qtdCompraa;
}
double getGanhoTotal(List<PedidosConcluidosStruct> pedidosFiltrados) {
  // Esta função soma o valor total de venda de todos os pedidos filtrados.
  if (pedidosFiltrados.isEmpty) {
    return 0.0;
  }

  double totalGanhos = 0.0;
  for (var pedido in pedidosFiltrados) {
    totalGanhos += pedido.total;
  }
  return totalGanhos;
}

double getGastoTotal(
    List<PedidosConcluidosStruct> pedidosFiltrados,
    List<ProdutosStruct> todosProdutos,
    ) {
  // Esta função calcula o custo total (gasto) dos pedidos.
  // Ela faz isso iterando em cada item de cada pedido,
  // encontrando o custo do produto correspondente e multiplicando pela quantidade.

  double totalGastos = 0.0;
  if (pedidosFiltrados.isEmpty || todosProdutos.isEmpty) {
    return 0.0;
  }

  // Loop 1: Passa por cada pedido concluído
  for (var pedido in pedidosFiltrados) {

    // Loop 2: Passa por cada item vendido nesse pedido
    for (var itemVendido in pedido.itens) {

      // Encontra o ProdutoStruct correspondente
      final produto = todosProdutos.firstWhereOrNull(
            (p) => p.nome == itemVendido.nome,
      );

      // Se o produto for encontrado, soma o seu custo
      if (produto != null) {
        // Custo = (Custo do Produto) * (Quantidade Vendida)
        totalGastos += (produto.valorCusto * itemVendido.quantidade);
      }
    }
  }
  return totalGastos;
}
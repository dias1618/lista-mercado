import '../entity/item_compra.dart';
import '../entity/item_modelo.dart';
import '../value/ordenacao_itens_modo.dart';

class OrdenacaoItens {
  List<ItemModelo> aplicar(List<ItemModelo> itens, OrdenacaoItensModo modo) {
    final copia = List<ItemModelo>.from(itens);
    _ordenarPorModo(
      copia,
      modo,
      produtoDe: (item) => item.produto,
      categoriaDe: (item) => item.categoria,
      ordemDe: (item) => item.ordemCadastro,
    );
    return copia;
  }

  List<ItemCompra> aplicarItensCompra(
    List<ItemCompra> itens,
    OrdenacaoItensModo modo,
  ) {
    final copia = List<ItemCompra>.from(itens);
    _ordenarPorModo(
      copia,
      modo,
      produtoDe: (item) => item.produto,
      categoriaDe: (item) => item.categoria,
      ordemDe: (item) => item.ordemCadastro,
    );
    return copia;
  }

  void _ordenarPorModo<T>(
    List<T> copia,
    OrdenacaoItensModo modo, {
    required String Function(T) produtoDe,
    required String Function(T) categoriaDe,
    required int Function(T) ordemDe,
  }) {
    switch (modo) {
      case OrdenacaoItensModo.nome:
        copia.sort(
          (a, b) =>
              produtoDe(a).toLowerCase().compareTo(produtoDe(b).toLowerCase()),
        );
      case OrdenacaoItensModo.categoria:
        copia.sort((a, b) {
          final porCategoria = categoriaDe(a)
              .toLowerCase()
              .compareTo(categoriaDe(b).toLowerCase());
          if (porCategoria != 0) return porCategoria;
          return produtoDe(a)
              .toLowerCase()
              .compareTo(produtoDe(b).toLowerCase());
        });
      case OrdenacaoItensModo.ordemCadastro:
        copia.sort((a, b) => ordemDe(a).compareTo(ordemDe(b)));
    }
  }
}
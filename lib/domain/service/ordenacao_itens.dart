import '../entity/item_modelo.dart';
import '../value/ordenacao_itens_modo.dart';

class OrdenacaoItens {
  List<ItemModelo> aplicar(List<ItemModelo> itens, OrdenacaoItensModo modo) {
    final copia = List<ItemModelo>.from(itens);
    switch (modo) {
      case OrdenacaoItensModo.nome:
        copia.sort((a, b) => a.produto.toLowerCase().compareTo(b.produto.toLowerCase()));
      case OrdenacaoItensModo.categoria:
        copia.sort((a, b) {
          final porCategoria =
              a.categoria.toLowerCase().compareTo(b.categoria.toLowerCase());
          if (porCategoria != 0) return porCategoria;
          return a.produto.toLowerCase().compareTo(b.produto.toLowerCase());
        });
      case OrdenacaoItensModo.ordemCadastro:
        copia.sort((a, b) => a.ordemCadastro.compareTo(b.ordemCadastro));
    }
    return copia;
  }
}
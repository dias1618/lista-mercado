import '../catalogo/catalogo_mensagens.dart';
import '../exception/alerta_exception.dart';
import 'item_modelo.dart';

class ModeloLista {
  ModeloLista({
    required CatalogoMensagens catalogoMensagens,
    required this.id,
    required String nome,
    List<ItemModelo>? itens,
  })  : nome = nome.trim(),
        itens = List.unmodifiable(itens ?? const []) {
    if (this.nome.isEmpty) {
      throw AlertaException(catalogoMensagens.campoObrigatorio('Nome da lista'));
    }
  }

  ModeloLista.restaurar({
    required this.id,
    required this.nome,
    required List<ItemModelo> itens,
  }) : itens = List.unmodifiable(itens);

  final String id;
  final String nome;
  final List<ItemModelo> itens;

  ModeloLista comNome(String novoNome, CatalogoMensagens catalogoMensagens) {
    return ModeloLista(
      catalogoMensagens: catalogoMensagens,
      id: id,
      nome: novoNome,
      itens: itens,
    );
  }

  ModeloLista comItens(List<ItemModelo> novosItens, CatalogoMensagens catalogoMensagens) {
    return ModeloLista(
      catalogoMensagens: catalogoMensagens,
      id: id,
      nome: nome,
      itens: novosItens,
    );
  }
}
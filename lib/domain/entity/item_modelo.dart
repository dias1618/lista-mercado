import '../catalogo/catalogo_mensagens.dart';
import '../catalogo/catalogo_sistema.dart';
import '../exception/alerta_exception.dart';

class ItemModelo {
  ItemModelo({
    required CatalogoMensagens catalogoMensagens,
    required CatalogoSistema catalogoSistema,
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
    required int ordemCadastro,
  })  : produto = produto.trim(),
        quantidade = quantidade,
        unidade = catalogoSistema.normalizarUnidade(unidade),
        categoria = categoria.trim(),
        ordemCadastro = ordemCadastro {
    if (this.produto.isEmpty) {
      throw AlertaException(catalogoMensagens.campoObrigatorio('Produto'));
    }
    if (this.quantidade <= 0) {
      throw AlertaException(catalogoMensagens.valorInvalido('Quantidade'));
    }
    if (!catalogoSistema.unidadeValida(this.unidade)) {
      throw AlertaException(catalogoMensagens.valorInvalido('Unidade'));
    }
    if (!catalogoSistema.categoriaValida(this.categoria)) {
      throw AlertaException(catalogoMensagens.valorInvalido('Categoria'));
    }
  }

  ItemModelo.restaurar({
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
    required this.ordemCadastro,
  });

  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
  final int ordemCadastro;
}
import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/catalogo/catalogo_sistema.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/entity/item_modelo.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class AdicionarItemCompraUseCase {
  AdicionarItemCompraUseCase({
    required CatalogoMensagens catalogoMensagens,
    required CatalogoSistema catalogoSistema,
    required CompraRepository compraRepository,
  })  : _catalogoMensagens = catalogoMensagens,
        _catalogoSistema = catalogoSistema,
        _compraRepository = compraRepository;

  final CatalogoMensagens _catalogoMensagens;
  final CatalogoSistema _catalogoSistema;
  final CompraRepository _compraRepository;

  Future<void> execute({
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
  }) async {
    final compraSessao = await _compraRepository.obterSessaoAtiva();
    if (compraSessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    final itemModelo = ItemModelo(
      catalogoMensagens: _catalogoMensagens,
      catalogoSistema: _catalogoSistema,
      produto: produto,
      quantidade: quantidade,
      unidade: unidade,
      categoria: categoria,
      ordemCadastro: 0,
    );
    final proximaOrdem = compraSessao.itens.isEmpty
        ? 1
        : compraSessao.itens
                .map((i) => i.ordemCadastro)
                .reduce((a, b) => a > b ? a : b) +
            1;
    final proximoId = compraSessao.itens.isEmpty
        ? 1
        : compraSessao.itens.map((i) => i.id).reduce((a, b) => a > b ? a : b) +
            1;
    final itemCompra = ItemCompra.restaurar(
      id: proximoId,
      produto: itemModelo.produto,
      quantidade: itemModelo.quantidade,
      unidade: itemModelo.unidade,
      categoria: itemModelo.categoria,
      ordemCadastro: proximaOrdem,
      comprado: false,
    );
    await _compraRepository.salvarSessao(
      compraSessao.comItens([...compraSessao.itens, itemCompra]),
    );
  }
}
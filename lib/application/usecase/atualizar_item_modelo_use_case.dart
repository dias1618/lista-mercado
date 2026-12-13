import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/catalogo/catalogo_sistema.dart';
import '../../domain/entity/item_modelo.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/modelo_lista_repository.dart';

class AtualizarItemModeloUseCase {
  AtualizarItemModeloUseCase({
    required CatalogoMensagens catalogoMensagens,
    required CatalogoSistema catalogoSistema,
    required ModeloListaRepository modeloListaRepository,
  })  : _catalogoMensagens = catalogoMensagens,
        _catalogoSistema = catalogoSistema,
        _modeloListaRepository = modeloListaRepository;

  final CatalogoMensagens _catalogoMensagens;
  final CatalogoSistema _catalogoSistema;
  final ModeloListaRepository _modeloListaRepository;

  Future<void> execute({
    required String modeloId,
    required int ordemCadastro,
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
  }) async {
    final modeloLista = await _modeloListaRepository.obterPorId(modeloId);
    if (modeloLista == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Lista'));
    }
    final existe = modeloLista.itens
        .any((item) => item.ordemCadastro == ordemCadastro);
    if (!existe) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Item'));
    }
    final itemModelo = ItemModelo(
      catalogoMensagens: _catalogoMensagens,
      catalogoSistema: _catalogoSistema,
      produto: produto,
      quantidade: quantidade,
      unidade: unidade,
      categoria: categoria,
      ordemCadastro: ordemCadastro,
    );
    final itensAtualizados = modeloLista.itens
        .map(
          (item) =>
              item.ordemCadastro == ordemCadastro ? itemModelo : item,
        )
        .toList(growable: false);
    await _modeloListaRepository.salvar(
      modeloLista.comItens(itensAtualizados, _catalogoMensagens),
    );
  }
}
import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/catalogo/catalogo_sistema.dart';
import '../../domain/entity/item_modelo.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/modelo_lista_repository.dart';

class AdicionarItemModeloUseCase {
  AdicionarItemModeloUseCase({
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
    required String produto,
    required double quantidade,
    required String unidade,
    required String categoria,
  }) async {
    final modeloLista = await _modeloListaRepository.obterPorId(modeloId);
    if (modeloLista == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Lista'));
    }
    final proximaOrdem = modeloLista.itens.isEmpty
        ? 1
        : modeloLista.itens
                .map((i) => i.ordemCadastro)
                .reduce((a, b) => a > b ? a : b) +
            1;
    final itemModelo = ItemModelo(
      catalogoMensagens: _catalogoMensagens,
      catalogoSistema: _catalogoSistema,
      produto: produto,
      quantidade: quantidade,
      unidade: unidade,
      categoria: categoria,
      ordemCadastro: proximaOrdem,
    );
  final itensAtualizados = [...modeloLista.itens, itemModelo];
    final atualizado =
        modeloLista.comItens(itensAtualizados, _catalogoMensagens);
    await _modeloListaRepository.salvar(atualizado);
  }
}
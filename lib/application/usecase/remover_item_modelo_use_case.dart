import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/modelo_lista_repository.dart';

class RemoverItemModeloUseCase {
  RemoverItemModeloUseCase({
    required CatalogoMensagens catalogoMensagens,
    required ModeloListaRepository modeloListaRepository,
  })  : _catalogoMensagens = catalogoMensagens,
        _modeloListaRepository = modeloListaRepository;

  final CatalogoMensagens _catalogoMensagens;
  final ModeloListaRepository _modeloListaRepository;

  Future<void> execute({
    required String modeloId,
    required int ordemCadastro,
  }) async {
    final modeloLista = await _modeloListaRepository.obterPorId(modeloId);
    if (modeloLista == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Lista'));
    }
    final itensRestantes = modeloLista.itens
        .where((item) => item.ordemCadastro != ordemCadastro)
        .toList(growable: false);
    if (itensRestantes.length == modeloLista.itens.length) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Item'));
    }
    await _modeloListaRepository.salvar(
      modeloLista.comItens(itensRestantes, _catalogoMensagens),
    );
  }
}
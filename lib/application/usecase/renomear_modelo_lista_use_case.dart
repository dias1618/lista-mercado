import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/modelo_lista_repository.dart';

class RenomearModeloListaUseCase {
  RenomearModeloListaUseCase({
    required CatalogoMensagens catalogoMensagens,
    required ModeloListaRepository modeloListaRepository,
  })  : _catalogoMensagens = catalogoMensagens,
        _modeloListaRepository = modeloListaRepository;

  final CatalogoMensagens _catalogoMensagens;
  final ModeloListaRepository _modeloListaRepository;

  Future<void> execute({required String id, required String novoNome}) async {
    final modeloLista = await _modeloListaRepository.obterPorId(id);
    if (modeloLista == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Lista'));
    }
    final renomeado = modeloLista.comNome(novoNome, _catalogoMensagens);
    await _modeloListaRepository.salvar(renomeado);
  }
}
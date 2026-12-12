import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/entity/mercado.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/mercado_repository.dart';

class AtualizarMercadoUseCase {
  AtualizarMercadoUseCase({
    required CatalogoMensagens catalogoMensagens,
    required MercadoRepository mercadoRepository,
  })  : _catalogoMensagens = catalogoMensagens,
        _mercadoRepository = mercadoRepository;

  final CatalogoMensagens _catalogoMensagens;
  final MercadoRepository _mercadoRepository;

  Future<void> execute({
    required String id,
    required String nome,
    String? endereco,
  }) async {
    final existente = await _mercadoRepository.obterPorId(id);
    if (existente == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Mercado'));
    }
    final mercado = Mercado(
      catalogoMensagens: _catalogoMensagens,
      id: id,
      nome: nome,
      endereco: endereco,
    );
    await _mercadoRepository.salvar(mercado);
  }
}
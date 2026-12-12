import 'package:uuid/uuid.dart';

import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/entity/mercado.dart';
import '../../domain/port/mercado_repository.dart';

class CriarMercadoUseCase {
  CriarMercadoUseCase({
    required CatalogoMensagens catalogoMensagens,
    required MercadoRepository mercadoRepository,
    Uuid? uuid,
  })  : _catalogoMensagens = catalogoMensagens,
        _mercadoRepository = mercadoRepository,
        _uuid = uuid ?? const Uuid();

  final CatalogoMensagens _catalogoMensagens;
  final MercadoRepository _mercadoRepository;
  final Uuid _uuid;

  Future<void> execute({required String nome, String? endereco}) async {
    final mercado = Mercado(
      catalogoMensagens: _catalogoMensagens,
      id: _uuid.v4(),
      nome: nome,
      endereco: endereco,
    );
    await _mercadoRepository.salvar(mercado);
  }
}
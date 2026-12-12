import 'package:uuid/uuid.dart';

import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/entity/modelo_lista.dart';
import '../../domain/port/modelo_lista_repository.dart';

class CriarModeloListaUseCase {
  CriarModeloListaUseCase({
    required CatalogoMensagens catalogoMensagens,
    required ModeloListaRepository modeloListaRepository,
    Uuid? uuid,
  })  : _catalogoMensagens = catalogoMensagens,
        _modeloListaRepository = modeloListaRepository,
        _uuid = uuid ?? const Uuid();

  final CatalogoMensagens _catalogoMensagens;
  final ModeloListaRepository _modeloListaRepository;
  final Uuid _uuid;

  Future<void> execute({required String nome}) async {
    final modeloLista = ModeloLista(
      catalogoMensagens: _catalogoMensagens,
      id: _uuid.v4(),
      nome: nome,
    );
    await _modeloListaRepository.salvar(modeloLista);
  }
}
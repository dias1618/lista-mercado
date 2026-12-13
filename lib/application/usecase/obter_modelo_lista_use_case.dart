import '../../domain/entity/modelo_lista.dart';
import '../../domain/port/modelo_lista_repository.dart';

class ObterModeloListaUseCase {
  ObterModeloListaUseCase({
    required ModeloListaRepository modeloListaRepository,
  }) : _modeloListaRepository = modeloListaRepository;

  final ModeloListaRepository _modeloListaRepository;

  Future<ModeloLista?> execute(String id) =>
      _modeloListaRepository.obterPorId(id);
}
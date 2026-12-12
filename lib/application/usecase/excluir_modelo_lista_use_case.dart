import '../../domain/port/modelo_lista_repository.dart';

class ExcluirModeloListaUseCase {
  ExcluirModeloListaUseCase({
    required ModeloListaRepository modeloListaRepository,
  }) : _modeloListaRepository = modeloListaRepository;

  final ModeloListaRepository _modeloListaRepository;

  Future<void> execute(String id) async {
    await _modeloListaRepository.excluir(id);
  }
}
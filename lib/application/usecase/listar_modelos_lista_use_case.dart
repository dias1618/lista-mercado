import '../../domain/entity/modelo_lista.dart';
import '../../domain/port/modelo_lista_repository.dart';

class ListarModelosListaUseCase {
  ListarModelosListaUseCase({
    required ModeloListaRepository modeloListaRepository,
  }) : _modeloListaRepository = modeloListaRepository;

  final ModeloListaRepository _modeloListaRepository;

  Future<List<ModeloLista>> execute() => _modeloListaRepository.listar();
}
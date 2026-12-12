import '../../domain/entity/mercado.dart';
import '../../domain/port/mercado_repository.dart';

class ListarMercadosUseCase {
  ListarMercadosUseCase({required MercadoRepository mercadoRepository})
      : _mercadoRepository = mercadoRepository;

  final MercadoRepository _mercadoRepository;

  Future<List<Mercado>> execute() => _mercadoRepository.listar();
}
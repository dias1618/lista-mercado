import '../../domain/port/mercado_repository.dart';

class ExcluirMercadoUseCase {
  ExcluirMercadoUseCase({required MercadoRepository mercadoRepository})
      : _mercadoRepository = mercadoRepository;

  final MercadoRepository _mercadoRepository;

  Future<void> execute(String id) => _mercadoRepository.excluir(id);
}
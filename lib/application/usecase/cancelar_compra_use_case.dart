import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class CancelarCompraUseCase {
  CancelarCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<void> execute() async {
    final compraSessao = await _compraRepository.obterSessaoAtiva();
    if (compraSessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    await _compraRepository.limparSessao();
  }
}
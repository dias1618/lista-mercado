import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class AtualizarDataCompraUseCase {
  AtualizarDataCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<void> execute(DateTime novaData) async {
    final sessao = await _compraRepository.obterSessaoAtiva();
    if (sessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    final atualizada = sessao.comData(novaData);
    await _compraRepository.salvarSessao(atualizada);
  }
}
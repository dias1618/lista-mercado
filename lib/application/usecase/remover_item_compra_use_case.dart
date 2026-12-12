import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class RemoverItemCompraUseCase {
  RemoverItemCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<void> execute(int itemId) async {
    final compraSessao = await _compraRepository.obterSessaoAtiva();
    if (compraSessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    final itensRestantes =
        compraSessao.itens.where((item) => item.id != itemId).toList();
    if (itensRestantes.length == compraSessao.itens.length) {
      throw AlertaException('Item não encontrado na compra.');
    }
    await _compraRepository.salvarSessao(
      compraSessao.comItens(itensRestantes),
    );
  }
}
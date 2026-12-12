import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class AtualizarItemCompraUseCase {
  AtualizarItemCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<void> execute({
    required int itemId,
    bool? comprado,
    String? mercado,
    double? valor,
    bool limparMercado = false,
    bool limparValor = false,
  }) async {
    final sessao = await _compraRepository.obterSessaoAtiva();
    if (sessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    final itens = sessao.itens.map((item) {
      if (item.id != itemId) return item;
      var atualizado = item;
      if (comprado != null) {
        atualizado = atualizado.marcarComprado(comprado);
      }
      if (limparMercado || limparValor || mercado != null || valor != null) {
        atualizado = atualizado.comOpcionais(
          mercado: limparMercado ? '' : mercado ?? atualizado.mercado,
          valor: limparValor ? null : valor ?? atualizado.valor,
        );
      }
      return atualizado;
    }).toList();
    if (!itens.any((i) => i.id == itemId)) {
      throw AlertaException('Item não encontrado na compra.');
    }
    await _compraRepository.salvarSessao(sessao.comItens(itens));
  }
}
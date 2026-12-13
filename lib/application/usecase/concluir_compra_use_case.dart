import 'package:uuid/uuid.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class ConcluirCompraUseCase {
  ConcluirCompraUseCase({
    required CompraRepository compraRepository,
    Uuid? uuid,
  })  : _compraRepository = compraRepository,
        _uuid = uuid ?? const Uuid();

  final CompraRepository _compraRepository;
  final Uuid _uuid;

  Future<String> execute({
    required bool precoPorItemHabilitado,
    double? valorTotalCompra,
  }) async {
    final sessao = await _compraRepository.obterSessaoAtiva();
    if (sessao == null) {
      throw AlertaException('Não há compra em andamento.');
    }
    if (valorTotalCompra != null && valorTotalCompra < 0) {
      throw AlertaException('O valor total não pode ser negativo.');
    }
    final historico = CompraHistorico.restaurar(
      id: _uuid.v4(),
      modeloNome: sessao.modeloNome,
      dataCompra: sessao.dataCompra,
      itens: sessao.itens,
      precoPorItemHabilitado: precoPorItemHabilitado,
      valorTotalCompra: valorTotalCompra,
    );
    await _compraRepository.salvarHistorico(historico);
    await _compraRepository.limparSessao();
    return historico.id;
  }
}
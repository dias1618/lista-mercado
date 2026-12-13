import 'package:uuid/uuid.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';

class ConcluirCompraUseCase {
  ConcluirCompraUseCase({
    required CompraRepository compraRepository,
    Uuid? uuid,
    DateTime Function()? relogio,
  })  : _compraRepository = compraRepository,
        _uuid = uuid ?? const Uuid(),
        _relogio = relogio ?? DateTime.now;

  final CompraRepository _compraRepository;
  final Uuid _uuid;
  final DateTime Function() _relogio;

  /// Dia escolhido na sessão + horário em que a pessoa concluiu.
  static DateTime dataHoraConclusao({
    required DateTime dataCompraSessao,
    required DateTime instanteConclusao,
  }) {
    return DateTime(
      dataCompraSessao.year,
      dataCompraSessao.month,
      dataCompraSessao.day,
      instanteConclusao.hour,
      instanteConclusao.minute,
      instanteConclusao.second,
      instanteConclusao.millisecond,
    );
  }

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
    final dataHoraRegistro = dataHoraConclusao(
      dataCompraSessao: sessao.dataCompra,
      instanteConclusao: _relogio(),
    );
    final historico = CompraHistorico.restaurar(
      id: _uuid.v4(),
      modeloNome: sessao.modeloNome,
      dataCompra: dataHoraRegistro,
      itens: sessao.itens,
      precoPorItemHabilitado: precoPorItemHabilitado,
      valorTotalCompra: valorTotalCompra,
    );
    await _compraRepository.salvarHistorico(historico);
    await _compraRepository.limparSessao();
    return historico.id;
  }
}
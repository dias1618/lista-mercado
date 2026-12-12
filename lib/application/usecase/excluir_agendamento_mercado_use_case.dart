import '../../domain/port/agendamento_mercado_repository.dart';

class ExcluirAgendamentoMercadoUseCase {
  ExcluirAgendamentoMercadoUseCase({
    required AgendamentoMercadoRepository agendamentoMercadoRepository,
  }) : _agendamentoMercadoRepository = agendamentoMercadoRepository;

  final AgendamentoMercadoRepository _agendamentoMercadoRepository;

  Future<void> execute(String id) =>
      _agendamentoMercadoRepository.excluir(id);
}
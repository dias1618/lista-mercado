import '../../domain/entity/agendamento_mercado.dart';
import '../../domain/port/agendamento_mercado_repository.dart';

class ListarAgendamentosMercadoUseCase {
  ListarAgendamentosMercadoUseCase({
    required AgendamentoMercadoRepository agendamentoMercadoRepository,
  }) : _agendamentoMercadoRepository = agendamentoMercadoRepository;

  final AgendamentoMercadoRepository _agendamentoMercadoRepository;

  Future<List<AgendamentoMercado>> execute() =>
      _agendamentoMercadoRepository.listarFuturos();
}
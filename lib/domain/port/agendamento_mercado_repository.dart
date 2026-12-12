import '../entity/agendamento_mercado.dart';

abstract class AgendamentoMercadoRepository {
  Future<List<AgendamentoMercado>> listarFuturos({DateTime? aPartirDe});

  Future<void> salvar(AgendamentoMercado agendamentoMercado);

  Future<void> excluir(String id);
}
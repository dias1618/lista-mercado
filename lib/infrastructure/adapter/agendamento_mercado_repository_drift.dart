import 'package:drift/drift.dart';

import '../../domain/entity/agendamento_mercado.dart';
import '../../domain/port/agendamento_mercado_repository.dart';
import '../persistence/app_database.dart';

class AgendamentoMercadoRepositoryDrift implements AgendamentoMercadoRepository {
  AgendamentoMercadoRepositoryDrift({required AppDatabase appDatabase})
      : _appDatabase = appDatabase;

  final AppDatabase _appDatabase;

  @override
  Future<void> excluir(String id) async {
    await (_appDatabase.delete(_appDatabase.agendamentosMercado)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  @override
  Future<List<AgendamentoMercado>> listarFuturos({DateTime? aPartirDe}) async {
    final limite = (aPartirDe ?? DateTime.now()).millisecondsSinceEpoch;
    final rows = await (_appDatabase.select(_appDatabase.agendamentosMercado)
          ..where((t) => t.dataHoraEpoch.isBiggerOrEqualValue(limite))
          ..orderBy([(t) => OrderingTerm.asc(t.dataHoraEpoch)]))
        .get();
    return rows
        .map(
          (r) => AgendamentoMercado.restaurar(
            id: r.id,
            dataHora: DateTime.fromMillisecondsSinceEpoch(r.dataHoraEpoch),
            mercadoId: r.mercadoId,
            mercadoTexto: r.mercadoTexto,
            modeloId: r.modeloId,
            modeloNome: r.modeloNome,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> salvar(AgendamentoMercado agendamentoMercado) async {
    await _appDatabase.into(_appDatabase.agendamentosMercado).insertOnConflictUpdate(
          AgendamentosMercadoCompanion(
            id: Value(agendamentoMercado.id),
            dataHoraEpoch: Value(agendamentoMercado.dataHora.millisecondsSinceEpoch),
            mercadoId: Value(agendamentoMercado.mercadoId),
            mercadoTexto: Value(agendamentoMercado.mercadoTexto),
            modeloId: Value(agendamentoMercado.modeloId),
            modeloNome: Value(agendamentoMercado.modeloNome),
          ),
        );
  }
}
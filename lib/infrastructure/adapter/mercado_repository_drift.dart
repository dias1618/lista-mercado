import 'package:drift/drift.dart';

import '../../domain/entity/mercado.dart';
import '../../domain/port/mercado_repository.dart';
import '../persistence/app_database.dart';

class MercadoRepositoryDrift implements MercadoRepository {
  MercadoRepositoryDrift({required AppDatabase appDatabase})
      : _appDatabase = appDatabase;

  final AppDatabase _appDatabase;

  @override
  Future<void> excluir(String id) async {
    await (_appDatabase.delete(_appDatabase.mercadosCadastro)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  @override
  Future<List<Mercado>> listar() async {
    final rows = await (_appDatabase.select(_appDatabase.mercadosCadastro)
          ..orderBy([(t) => OrderingTerm.asc(t.nome)]))
        .get();
    return rows
        .map(
          (r) => Mercado.restaurar(
            id: r.id,
            nome: r.nome,
            endereco: r.endereco,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<Mercado?> obterPorId(String id) async {
    final row = await (_appDatabase.select(_appDatabase.mercadosCadastro)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return Mercado.restaurar(
      id: row.id,
      nome: row.nome,
      endereco: row.endereco,
    );
  }

  @override
  Future<void> salvar(Mercado mercado) async {
    await _appDatabase.into(_appDatabase.mercadosCadastro).insertOnConflictUpdate(
          MercadosCadastroCompanion(
            id: Value(mercado.id),
            nome: Value(mercado.nome),
            endereco: Value(mercado.endereco),
          ),
        );
  }
}
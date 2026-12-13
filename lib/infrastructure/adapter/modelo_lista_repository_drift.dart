import 'package:drift/drift.dart';

import '../../domain/entity/item_modelo.dart';
import '../../domain/entity/modelo_lista.dart';
import '../../domain/port/modelo_lista_repository.dart';
import '../persistence/app_database.dart';

class ModeloListaRepositoryDrift implements ModeloListaRepository {
  ModeloListaRepositoryDrift({
    required AppDatabase appDatabase,
  }) : _appDatabase = appDatabase;

  final AppDatabase _appDatabase;

  @override
  Future<void> excluir(String id) async {
    await (_appDatabase.delete(_appDatabase.itensModelo)
          ..where((t) => t.modeloId.equals(id)))
        .go();
    await (_appDatabase.delete(_appDatabase.modelos)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  @override
  Future<List<ModeloLista>> listar() async {
    final modelos = await _appDatabase.select(_appDatabase.modelos).get();
    final resultado = <ModeloLista>[];
    for (final row in modelos) {
      resultado.add(await _mapearModelo(row.id, row.nome));
    }
    resultado.sort((a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()));
    return resultado;
  }

  @override
  Future<ModeloLista?> obterPorId(String id) async {
    final row = await (_appDatabase.select(_appDatabase.modelos)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapearModelo(row.id, row.nome);
  }

  @override
  Future<void> salvar(ModeloLista modeloLista) async {
    await _appDatabase.transaction(() async {
      await _appDatabase.into(_appDatabase.modelos).insertOnConflictUpdate(
            ModelosCompanion(
              id: Value(modeloLista.id),
              nome: Value(modeloLista.nome),
            ),
          );
      await (_appDatabase.delete(_appDatabase.itensModelo)
            ..where((t) => t.modeloId.equals(modeloLista.id)))
          .go();
      for (final item in modeloLista.itens) {
        await _appDatabase.into(_appDatabase.itensModelo).insert(
              ItensModeloCompanion.insert(
                modeloId: modeloLista.id,
                produto: item.produto,
                quantidade: item.quantidade,
                unidade: item.unidade,
                categoria: item.categoria,
                ordemCadastro: item.ordemCadastro,
              ),
            );
      }
    });
  }

  Future<ModeloLista> _mapearModelo(String id, String nome) async {
    final linhas = await (_appDatabase.select(_appDatabase.itensModelo)
          ..where((t) => t.modeloId.equals(id))
          ..orderBy([(t) => OrderingTerm.asc(t.ordemCadastro)]))
        .get();
    final itens = linhas
        .map(
          (l) => ItemModelo.restaurar(
            produto: l.produto,
            quantidade: l.quantidade,
            unidade: l.unidade,
            categoria: l.categoria,
            ordemCadastro: l.ordemCadastro,
          ),
        )
        .toList();
    return ModeloLista.restaurar(id: id, nome: nome, itens: itens);
  }
}
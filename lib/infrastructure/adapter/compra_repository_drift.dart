import 'package:drift/drift.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/port/compra_repository.dart';
import '../persistence/app_database.dart';

class CompraRepositoryDrift implements CompraRepository {
  CompraRepositoryDrift({required AppDatabase appDatabase})
      : _appDatabase = appDatabase;

  static const _sessaoAtivaId = 'ativa';

  final AppDatabase _appDatabase;

  @override
  Future<void> limparSessao() async {
    await (_appDatabase.delete(_appDatabase.compraSessaoItens)
          ..where((t) => t.sessaoId.equals(_sessaoAtivaId)))
        .go();
    await (_appDatabase.delete(_appDatabase.compraSessaoCabecalho)
          ..where((t) => t.id.equals(_sessaoAtivaId)))
        .go();
  }

  @override
  Future<CompraSessao?> obterSessaoAtiva() async {
    final cab = await (_appDatabase.select(_appDatabase.compraSessaoCabecalho)
          ..where((t) => t.id.equals(_sessaoAtivaId)))
        .getSingleOrNull();
    if (cab == null) return null;
    final itens = await (_appDatabase.select(_appDatabase.compraSessaoItens)
          ..where((t) => t.sessaoId.equals(_sessaoAtivaId))
          ..orderBy([(t) => OrderingTerm.asc(t.ordemCadastro)]))
        .get();
    return CompraSessao.restaurar(
      id: cab.id,
      modeloId: cab.modeloId,
      modeloNome: cab.modeloNome,
      dataCompra: DateTime.fromMillisecondsSinceEpoch(cab.dataCompraEpoch),
      itens: itens.map(_mapearItemSessao).toList(growable: false),
    );
  }

  @override
  Future<void> salvarSessao(CompraSessao compraSessao) async {
    await _appDatabase.transaction(() async {
      await (_appDatabase.delete(_appDatabase.compraSessaoItens)
            ..where((t) => t.sessaoId.equals(_sessaoAtivaId)))
          .go();
      await (_appDatabase.delete(_appDatabase.compraSessaoCabecalho)
            ..where((t) => t.id.equals(_sessaoAtivaId)))
          .go();
      await _appDatabase.into(_appDatabase.compraSessaoCabecalho).insert(
            CompraSessaoCabecalhoCompanion.insert(
              id: _sessaoAtivaId,
              modeloId: compraSessao.modeloId,
              modeloNome: compraSessao.modeloNome,
              dataCompraEpoch: compraSessao.dataCompra.millisecondsSinceEpoch,
            ),
          );
      for (final item in compraSessao.itens) {
        await _appDatabase.into(_appDatabase.compraSessaoItens).insert(
              CompraSessaoItensCompanion(
                id: Value(item.id),
                sessaoId: Value(_sessaoAtivaId),
                produto: Value(item.produto),
                quantidade: Value(item.quantidade),
                unidade: Value(item.unidade),
                categoria: Value(item.categoria),
                ordemCadastro: Value(item.ordemCadastro),
                comprado: Value(item.comprado),
                mercado: Value(item.mercado),
                valor: Value(item.valor),
              ),
            );
      }
    });
  }

  @override
  Future<List<CompraHistorico>> listarHistorico() async {
    final cabecalhos = await (_appDatabase.select(_appDatabase.compraHistoricoCabecalho)
          ..orderBy([
            (t) => OrderingTerm.desc(t.dataCompraEpoch),
          ]))
        .get();
    final resultado = <CompraHistorico>[];
    for (final cab in cabecalhos) {
      resultado.add(
        await _mapearHistorico(
          cab.id,
          cab.modeloNome,
          cab.dataCompraEpoch,
          cab.precoPorItemHabilitado,
          cab.valorTotalCompra,
        ),
      );
    }
    return resultado;
  }

  @override
  Future<CompraHistorico?> obterHistoricoPorId(String id) async {
    final cab = await (_appDatabase.select(_appDatabase.compraHistoricoCabecalho)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (cab == null) return null;
    return _mapearHistorico(
      cab.id,
      cab.modeloNome,
      cab.dataCompraEpoch,
      cab.precoPorItemHabilitado,
      cab.valorTotalCompra,
    );
  }

  @override
  Future<void> salvarHistorico(CompraHistorico compraHistorico) async {
    await _appDatabase.into(_appDatabase.compraHistoricoCabecalho).insert(
          CompraHistoricoCabecalhoCompanion.insert(
            id: compraHistorico.id,
            modeloNome: compraHistorico.modeloNome,
            dataCompraEpoch: compraHistorico.dataCompra.millisecondsSinceEpoch,
            precoPorItemHabilitado: Value(
              compraHistorico.precoPorItemHabilitado,
            ),
            valorTotalCompra: Value(compraHistorico.valorTotalCompra),
          ),
        );
    for (final item in compraHistorico.itens) {
      await _appDatabase.into(_appDatabase.compraHistoricoItens).insert(
            CompraHistoricoItensCompanion.insert(
              historicoId: compraHistorico.id,
              produto: item.produto,
              quantidade: item.quantidade,
              unidade: item.unidade,
              categoria: item.categoria,
              ordemCadastro: item.ordemCadastro,
              comprado: item.comprado,
              mercado: Value(item.mercado),
              valor: Value(item.valor),
            ),
          );
    }
  }

  Future<CompraHistorico> _mapearHistorico(
    String id,
    String modeloNome,
    int epoch,
    bool precoPorItemHabilitado,
    double? valorTotalCompra,
  ) async {
    final itens = await (_appDatabase.select(_appDatabase.compraHistoricoItens)
          ..where((t) => t.historicoId.equals(id))
          ..orderBy([(t) => OrderingTerm.asc(t.ordemCadastro)]))
        .get();
    return CompraHistorico.restaurar(
      id: id,
      modeloNome: modeloNome,
      dataCompra: DateTime.fromMillisecondsSinceEpoch(epoch),
      itens: itens.map(_mapearItemHistorico).toList(growable: false),
      precoPorItemHabilitado: precoPorItemHabilitado,
      valorTotalCompra: valorTotalCompra,
    );
  }

  ItemCompra _mapearItemSessao(CompraSessaoIten row) => ItemCompra.restaurar(
        id: row.id,
        produto: row.produto,
        quantidade: row.quantidade,
        unidade: row.unidade,
        categoria: row.categoria,
        ordemCadastro: row.ordemCadastro,
        comprado: row.comprado,
        mercado: row.mercado,
        valor: row.valor,
      );

  ItemCompra _mapearItemHistorico(CompraHistoricoIten row) =>
      ItemCompra.restaurar(
        id: row.id,
        produto: row.produto,
        quantidade: row.quantidade,
        unidade: row.unidade,
        categoria: row.categoria,
        ordemCadastro: row.ordemCadastro,
        comprado: row.comprado,
        mercado: row.mercado,
        valor: row.valor,
      );

}
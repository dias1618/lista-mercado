import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Modelos,
  ItensModelo,
  CompraSessaoCabecalho,
  CompraSessaoItens,
  CompraHistoricoCabecalho,
  CompraHistoricoItens,
  MercadosCadastro,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator migrator) async {
          await migrator.createAll();
        },
        onUpgrade: (Migrator migrator, int from, int to) async {
          if (from < 2) {
            await migrator.createTable(compraSessaoCabecalho);
            await migrator.createTable(compraSessaoItens);
            await migrator.createTable(compraHistoricoCabecalho);
            await migrator.createTable(compraHistoricoItens);
          }
          if (from < 3) {
            await migrator.createTable(mercadosCadastro);
          }
          if (from < 4 && from >= 3) {
            await customStatement('DROP TABLE IF EXISTS agendamentos_mercado');
          }
          if (from < 5) {
            await customStatement(
              'ALTER TABLE compra_historico_cabecalho '
              'ADD COLUMN preco_por_item_habilitado INTEGER NOT NULL DEFAULT 0',
            );
            await customStatement(
              'ALTER TABLE compra_historico_cabecalho '
              'ADD COLUMN valor_total_compra REAL',
            );
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'lista_mercado');
  }

  static AppDatabase inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }
}
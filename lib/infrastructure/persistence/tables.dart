import 'package:drift/drift.dart';

class Modelos extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class ItensModelo extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get modeloId => text().references(Modelos, #id)();
  TextColumn get produto => text()();
  RealColumn get quantidade => real()();
  TextColumn get unidade => text()();
  TextColumn get categoria => text()();
  IntColumn get ordemCadastro => integer()();
}

class CompraSessaoCabecalho extends Table {
  TextColumn get id => text()();
  TextColumn get modeloId => text()();
  TextColumn get modeloNome => text()();
  IntColumn get dataCompraEpoch => integer()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class CompraSessaoItens extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessaoId => text()();
  TextColumn get produto => text()();
  RealColumn get quantidade => real()();
  TextColumn get unidade => text()();
  TextColumn get categoria => text()();
  IntColumn get ordemCadastro => integer()();
  BoolColumn get comprado => boolean().withDefault(const Constant(false))();
  TextColumn get mercado => text().nullable()();
  RealColumn get valor => real().nullable()();
}

class CompraHistoricoCabecalho extends Table {
  TextColumn get id => text()();
  TextColumn get modeloNome => text()();
  IntColumn get dataCompraEpoch => integer()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class CompraHistoricoItens extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get historicoId => text()();
  TextColumn get produto => text()();
  RealColumn get quantidade => real()();
  TextColumn get unidade => text()();
  TextColumn get categoria => text()();
  IntColumn get ordemCadastro => integer()();
  BoolColumn get comprado => boolean()();
  TextColumn get mercado => text().nullable()();
  RealColumn get valor => real().nullable()();
}

class MercadosCadastro extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get endereco => text().nullable()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class AgendamentosMercado extends Table {
  TextColumn get id => text()();
  IntColumn get dataHoraEpoch => integer()();
  TextColumn get mercadoId => text().nullable()();
  TextColumn get mercadoTexto => text().nullable()();
  TextColumn get modeloId => text().nullable()();
  TextColumn get modeloNome => text().nullable()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}
import 'package:drift/drift.dart';

/// Interceptor de teste que falha no enésimo INSERT cuja SQL contém [tabela].
class FalhaNoInsertInterceptor extends QueryInterceptor {
  FalhaNoInsertInterceptor({
    required this.tabela,
    required this.falhaNoOrdinal,
  });

  final String tabela;
  final int falhaNoOrdinal;
  int _contagemInserts = 0;
  bool _armado = false;

  void reiniciarContagem() {
    _contagemInserts = 0;
  }

  void armar() => _armado = true;

  void desarmar() {
    _armado = false;
    _contagemInserts = 0;
  }

  @override
  Future<int> runInsert(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) {
    if (!_armado) {
      return executor.runInsert(statement, args);
    }
    if (statement.contains(tabela)) {
      _contagemInserts++;
      if (_contagemInserts == falhaNoOrdinal) {
        throw StateError('falha injetada em teste NF-205');
      }
    }
    return executor.runInsert(statement, args);
  }
}
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/obter_compra_sessao_ativa_use_case.dart';
import 'package:lista_mercado/domain/entity/compra_sessao.dart';
import 'package:lista_mercado/domain/entity/item_compra.dart';
import 'package:lista_mercado/infrastructure/adapter/compra_repository_drift.dart';
import 'package:lista_mercado/infrastructure/persistence/app_database.dart';

import '../support/falha_no_insert_interceptor.dart';

CompraSessao _sessaoComItens({
  required String modeloId,
  required String modeloNome,
  required List<String> produtos,
}) {
  return CompraSessao.restaurar(
    id: 'ativa',
    modeloId: modeloId,
    modeloNome: modeloNome,
    dataCompra: DateTime(2025, 6, 1),
    itens: [
      for (var i = 0; i < produtos.length; i++)
        ItemCompra.restaurar(
          id: i + 1,
          produto: produtos[i],
          quantidade: 1,
          unidade: 'un',
          categoria: 'Geral',
          ordemCadastro: i + 1,
          comprado: false,
        ),
    ],
  );
}

AppDatabase _appDatabaseComInterceptor(
  FalhaNoInsertInterceptor falhaNoInsertInterceptor,
) {
  return AppDatabase(
    NativeDatabase.memory().interceptWith(falhaNoInsertInterceptor),
  );
}

void main() {
  test(
    'salvarSessao em transação mantém sessão anterior se insert de item falhar',
    () async {
      final falhaNoInsertInterceptor = FalhaNoInsertInterceptor(
        tabela: 'compra_sessao_itens',
        falhaNoOrdinal: 2,
      );
      final appDatabase = _appDatabaseComInterceptor(falhaNoInsertInterceptor);
      final compraRepositoryDrift = CompraRepositoryDrift(
        appDatabase: appDatabase,
      );

      final sessaoOriginal = _sessaoComItens(
        modeloId: 'm1',
        modeloNome: 'Feira',
        produtos: ['Leite', 'Pão', 'Ovos'],
      );
      await compraRepositoryDrift.salvarSessao(sessaoOriginal);

      final sessaoNova = _sessaoComItens(
        modeloId: 'm2',
        modeloNome: 'Outra',
        produtos: ['X', 'Y', 'Z'],
      );
      falhaNoInsertInterceptor.reiniciarContagem();
      falhaNoInsertInterceptor.armar();
      await expectLater(
        compraRepositoryDrift.salvarSessao(sessaoNova),
        throwsA(isA<StateError>()),
      );

      final lida = await compraRepositoryDrift.obterSessaoAtiva();
      expect(lida, isNotNull);
      expect(lida!.modeloId, 'm1');
      expect(lida.modeloNome, 'Feira');
      expect(lida.itens.map((i) => i.produto), ['Leite', 'Pão', 'Ovos']);
      await appDatabase.close();
    },
  );

  test('salvarSessao persiste sessão legível pelo use case de leitura', () async {
    final appDatabase = AppDatabase.inMemory();
    final compraRepositoryDrift = CompraRepositoryDrift(
      appDatabase: appDatabase,
    );
    final obterCompraSessaoAtivaUseCase = ObterCompraSessaoAtivaUseCase(
      compraRepository: compraRepositoryDrift,
    );

    final sessao = _sessaoComItens(
      modeloId: 'm1',
      modeloNome: 'Feira',
      produtos: ['Leite'],
    );
    await compraRepositoryDrift.salvarSessao(sessao);

    final lida = await obterCompraSessaoAtivaUseCase.execute();
    expect(lida?.modeloNome, 'Feira');
    expect(lida?.itens, hasLength(1));
    expect(lida?.itens.first.produto, 'Leite');
    await appDatabase.close();
  });
}
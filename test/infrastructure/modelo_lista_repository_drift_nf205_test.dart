import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/entity/item_modelo.dart';
import 'package:lista_mercado/domain/entity/modelo_lista.dart';
import 'package:lista_mercado/infrastructure/adapter/modelo_lista_repository_drift.dart';
import 'package:lista_mercado/infrastructure/persistence/app_database.dart';

import '../support/falha_no_insert_interceptor.dart';

ModeloLista _modeloComProdutos({
  required CatalogoMensagens catalogoMensagens,
  required String id,
  required String nome,
  required List<String> produtos,
}) {
  return ModeloLista.restaurar(
    id: id,
    nome: nome,
    itens: [
      for (var i = 0; i < produtos.length; i++)
        ItemModelo.restaurar(
          produto: produtos[i],
          quantidade: 1,
          unidade: 'un',
          categoria: 'Geral',
          ordemCadastro: i + 1,
        ),
    ],
  );
}

void main() {
  final catalogoMensagens = CatalogoMensagens();

  test(
    'salvar modelo em transação mantém itens anteriores se insert falhar',
    () async {
      final falhaNoInsertInterceptor = FalhaNoInsertInterceptor(
        tabela: 'itens_modelo',
        falhaNoOrdinal: 2,
      );
      final appDatabase = AppDatabase(
        NativeDatabase.memory().interceptWith(falhaNoInsertInterceptor),
      );
      final modeloListaRepositoryDrift = ModeloListaRepositoryDrift(
        appDatabase: appDatabase,
      );

      final modeloOriginal = _modeloComProdutos(
        catalogoMensagens: catalogoMensagens,
        id: 'm1',
        nome: 'Feira',
        produtos: ['Leite', 'Pão'],
      );
      await modeloListaRepositoryDrift.salvar(modeloOriginal);

      final modeloNovo = _modeloComProdutos(
        catalogoMensagens: catalogoMensagens,
        id: 'm1',
        nome: 'Feira',
        produtos: ['X', 'Y', 'Z'],
      );
      falhaNoInsertInterceptor.reiniciarContagem();
      falhaNoInsertInterceptor.armar();
      await expectLater(
        modeloListaRepositoryDrift.salvar(modeloNovo),
        throwsA(isA<StateError>()),
      );

      final lido = await modeloListaRepositoryDrift.obterPorId('m1');
      expect(lido, isNotNull);
      expect(lido!.itens.map((i) => i.produto), ['Leite', 'Pão']);
      await appDatabase.close();
    },
  );

  test('salvar modelo persiste itens recuperáveis por obterPorId', () async {
    final appDatabase = AppDatabase.inMemory();
    final modeloListaRepositoryDrift = ModeloListaRepositoryDrift(
      appDatabase: appDatabase,
    );

    await modeloListaRepositoryDrift.salvar(
      _modeloComProdutos(
        catalogoMensagens: catalogoMensagens,
        id: 'm1',
        nome: 'Feira',
        produtos: ['Leite', 'Pão'],
      ),
    );

    final lido = await modeloListaRepositoryDrift.obterPorId('m1');
    expect(lido?.nome, 'Feira');
    expect(lido?.itens.map((i) => i.produto), ['Leite', 'Pão']);
    await appDatabase.close();
  });
}
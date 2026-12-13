import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/adicionar_item_modelo_use_case.dart';
import 'package:lista_mercado/application/usecase/atualizar_item_modelo_use_case.dart';
import 'package:lista_mercado/application/usecase/remover_item_modelo_use_case.dart';
import 'package:lista_mercado/application/usecase/criar_modelo_lista_use_case.dart';
import 'package:lista_mercado/application/usecase/excluir_modelo_lista_use_case.dart';
import 'package:lista_mercado/application/usecase/listar_modelos_lista_use_case.dart';
import 'package:lista_mercado/application/usecase/renomear_modelo_lista_use_case.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';

import '../support/fake_modelo_lista_repository.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();
  final catalogoSistema = CatalogoSistema();

  test('criar modelo lista persiste no repositório', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Compras do mês');

    final modelos = await modeloListaRepository.listar();
    expect(modelos, hasLength(1));
    expect(modelos.first.nome, 'Compras do mês');
  });

  test('renomear modelo atualiza nome', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final renomearModeloListaUseCase = RenomearModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Antigo');
    final id = (await modeloListaRepository.listar()).first.id;

    await renomearModeloListaUseCase.execute(id: id, novoNome: 'Novo nome');

    final atualizado = await modeloListaRepository.obterPorId(id);
    expect(atualizado?.nome, 'Novo nome');
  });

  test('excluir modelo remove do repositório', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final excluirModeloListaUseCase = ExcluirModeloListaUseCase(
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Temporário');
    final id = (await modeloListaRepository.listar()).first.id;

    await excluirModeloListaUseCase.execute(id);

    expect(await modeloListaRepository.listar(), isEmpty);
  });

  test('listar modelos retorna todos cadastrados', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final listarModelosListaUseCase = ListarModelosListaUseCase(
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'A');
    await criarModeloListaUseCase.execute(nome: 'B');

    final nomes = (await listarModelosListaUseCase.execute())
        .map((m) => m.nome)
        .toList();

    expect(nomes, containsAll(['A', 'B']));
  });

  test('adicionar item ao modelo incrementa itens persistidos', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final adicionarItemModeloUseCase = AdicionarItemModeloUseCase(
      catalogoMensagens: catalogoMensagens,
      catalogoSistema: catalogoSistema,
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Churrasco');
    final id = (await modeloListaRepository.listar()).first.id;

    await adicionarItemModeloUseCase.execute(
      modeloId: id,
      produto: 'Picanha',
      quantidade: 2,
      unidade: 'kg',
      categoria: 'Carnes e frios',
    );

    expect(modeloListaRepository.itensDo(id), hasLength(1));
  });

  test('atualizar item altera produto e mantém ordem', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final adicionarItemModeloUseCase = AdicionarItemModeloUseCase(
      catalogoMensagens: catalogoMensagens,
      catalogoSistema: catalogoSistema,
      modeloListaRepository: modeloListaRepository,
    );
    final atualizarItemModeloUseCase = AtualizarItemModeloUseCase(
      catalogoMensagens: catalogoMensagens,
      catalogoSistema: catalogoSistema,
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Feira');
    final id = (await modeloListaRepository.listar()).first.id;
    await adicionarItemModeloUseCase.execute(
      modeloId: id,
      produto: 'Banana',
      quantidade: 1,
      unidade: 'UN',
      categoria: 'Hortifruti',
    );
    final ordem =
        (await modeloListaRepository.obterPorId(id))!.itens.first.ordemCadastro;

    await atualizarItemModeloUseCase.execute(
      modeloId: id,
      ordemCadastro: ordem,
      produto: 'Banana prata',
      quantidade: 6,
      unidade: 'UN',
      categoria: 'Hortifruti',
    );

    final item = (await modeloListaRepository.obterPorId(id))!.itens.single;
    expect(item.produto, 'Banana prata');
    expect(item.quantidade, 6);
    expect(item.ordemCadastro, ordem);
  });

  test('remover item reduz lista persistida', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    final criarModeloListaUseCase = CriarModeloListaUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );
    final adicionarItemModeloUseCase = AdicionarItemModeloUseCase(
      catalogoMensagens: catalogoMensagens,
      catalogoSistema: catalogoSistema,
      modeloListaRepository: modeloListaRepository,
    );
    final removerItemModeloUseCase = RemoverItemModeloUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
    );

    await criarModeloListaUseCase.execute(nome: 'Feira');
    final id = (await modeloListaRepository.listar()).first.id;
    await adicionarItemModeloUseCase.execute(
      modeloId: id,
      produto: 'A',
      quantidade: 1,
      unidade: 'UN',
      categoria: '',
    );
    await adicionarItemModeloUseCase.execute(
      modeloId: id,
      produto: 'B',
      quantidade: 1,
      unidade: 'UN',
      categoria: '',
    );
    final ordemA =
        (await modeloListaRepository.obterPorId(id))!.itens.first.ordemCadastro;

    await removerItemModeloUseCase.execute(
      modeloId: id,
      ordemCadastro: ordemA,
    );

    final itens = (await modeloListaRepository.obterPorId(id))!.itens;
    expect(itens, hasLength(1));
    expect(itens.single.produto, 'B');
  });
}
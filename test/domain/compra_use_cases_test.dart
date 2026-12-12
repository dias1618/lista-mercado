import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/concluir_compra_use_case.dart';
import 'package:lista_mercado/application/usecase/iniciar_compra_use_case.dart';
import 'package:lista_mercado/application/usecase/listar_historico_compra_use_case.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';
import 'package:lista_mercado/domain/entity/item_modelo.dart';
import 'package:lista_mercado/domain/entity/modelo_lista.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';

import '../support/fake_compra_repository.dart';
import '../support/fake_modelo_lista_repository.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();
  final catalogoSistema = CatalogoSistema();

  Future<void> semearModeloComItens(FakeModeloListaRepository repo) async {
    final modelo = ModeloLista(
      catalogoMensagens: catalogoMensagens,
      id: 'm1',
      nome: 'Feira',
      itens: [
        ItemModelo(
          catalogoMensagens: catalogoMensagens,
          catalogoSistema: catalogoSistema,
          produto: 'Leite',
          quantidade: 2,
          unidade: 'L',
          categoria: 'Laticínios',
          ordemCadastro: 1,
        ),
      ],
    );
    await repo.salvar(modelo);
  }

  test('iniciar compra copia itens do modelo', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );

    await iniciarCompraUseCase.execute(modeloId: 'm1');

    expect(compraRepository.sessaoAtiva?.itens, hasLength(1));
    expect(compraRepository.sessaoAtiva?.itens.first.produto, 'Leite');
    expect(compraRepository.sessaoAtiva?.itens.first.comprado, isFalse);
  });

  test('iniciar compra falha sem itens no modelo', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await modeloListaRepository.salvar(
      ModeloLista(
        catalogoMensagens: catalogoMensagens,
        id: 'vazio',
        nome: 'Vazio',
      ),
    );
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );

    expect(
      () => iniciarCompraUseCase.execute(modeloId: 'vazio'),
      throwsA(isA<AlertaException>()),
    );
  });

  test('concluir compra grava histórico e limpa sessão', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );
    final concluirCompraUseCase = ConcluirCompraUseCase(
      compraRepository: compraRepository,
    );
    final listarHistoricoCompraUseCase = ListarHistoricoCompraUseCase(
      compraRepository: compraRepository,
    );

    await iniciarCompraUseCase.execute(modeloId: 'm1');
    await concluirCompraUseCase.execute();

    expect(compraRepository.sessaoAtiva, isNull);
    final lista = await listarHistoricoCompraUseCase.execute();
    expect(lista, hasLength(1));
    expect(lista.first.modeloNome, 'Feira');
  });
}
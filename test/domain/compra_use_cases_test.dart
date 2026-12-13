import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/cancelar_compra_use_case.dart';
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

  test('iniciar compra retoma sessão da mesma lista sem descartar', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );

    final primeira = await iniciarCompraUseCase.execute(modeloId: 'm1');
    final itensMarcados = compraRepository.sessaoAtiva!.itens
        .map((i) => i.id == 1 ? i.marcarComprado(true) : i)
        .toList();
    await compraRepository.salvarSessao(
      compraRepository.sessaoAtiva!.comItens(itensMarcados),
    );

    final segunda = await iniciarCompraUseCase.execute(modeloId: 'm1');
    expect(segunda.itens.first.comprado, isTrue);
    expect(segunda.id, primeira.id);
  });

  test('iniciar compra copia itens do modelo', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );

    await iniciarCompraUseCase.execute(
      modeloId: 'm1',
      descartarSessaoAnterior: true,
    );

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

    await iniciarCompraUseCase.execute(
      modeloId: 'm1',
      descartarSessaoAnterior: true,
    );
    await concluirCompraUseCase.execute(
      precoPorItemHabilitado: true,
      valorTotalCompra: 42.5,
    );

    expect(compraRepository.sessaoAtiva, isNull);
    final lista = await listarHistoricoCompraUseCase.execute();
    expect(lista, hasLength(1));
    expect(lista.first.modeloNome, 'Feira');
    expect(lista.first.precoPorItemHabilitado, isTrue);
    expect(lista.first.valorTotalCompra, 42.5);
  });

  test('concluir grava data da sessão com hora da conclusão e ordena histórico', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );
    final instante = DateTime(2026, 12, 13, 18, 30, 45);
    final concluirCompraUseCase = ConcluirCompraUseCase(
      compraRepository: compraRepository,
      relogio: () => instante,
    );

    await iniciarCompraUseCase.execute(
      modeloId: 'm1',
      descartarSessaoAnterior: true,
    );
    final sessao = compraRepository.sessaoAtiva!;
    await compraRepository.salvarSessao(
      sessao.comData(DateTime(2026, 12, 10)),
    );

    await concluirCompraUseCase.execute(precoPorItemHabilitado: true);

    final lista = await ListarHistoricoCompraUseCase(
      compraRepository: compraRepository,
    ).execute();
    expect(lista.first.dataCompra.year, 2026);
    expect(lista.first.dataCompra.month, 12);
    expect(lista.first.dataCompra.day, 10);
    expect(lista.first.dataCompra.hour, 18);
    expect(lista.first.dataCompra.minute, 30);

    await iniciarCompraUseCase.execute(
      modeloId: 'm1',
      descartarSessaoAnterior: true,
    );
    final concluirMaisTarde = ConcluirCompraUseCase(
      compraRepository: compraRepository,
      relogio: () => instante.add(const Duration(hours: 2)),
    );
    await concluirMaisTarde.execute(precoPorItemHabilitado: true);

    final ordenada = await ListarHistoricoCompraUseCase(
      compraRepository: compraRepository,
    ).execute();
    expect(ordenada, hasLength(2));
    expect(ordenada.first.dataCompra.isAfter(ordenada.last.dataCompra), isTrue);
  });

  test('concluir compra grava snapshot com preço por item desligado', () async {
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

    await iniciarCompraUseCase.execute(
      modeloId: 'm1',
      descartarSessaoAnterior: true,
    );
    await concluirCompraUseCase.execute(precoPorItemHabilitado: false);

    final lista = await ListarHistoricoCompraUseCase(
      compraRepository: compraRepository,
    ).execute();
    expect(lista.first.precoPorItemHabilitado, isFalse);
    expect(lista.first.valorTotalCompra, isNull);
  });

  test('cancelar compra remove sessão ativa', () async {
    final modeloListaRepository = FakeModeloListaRepository();
    await semearModeloComItens(modeloListaRepository);
    final compraRepository = FakeCompraRepository();
    final iniciarCompraUseCase = IniciarCompraUseCase(
      catalogoMensagens: catalogoMensagens,
      modeloListaRepository: modeloListaRepository,
      compraRepository: compraRepository,
    );
    final cancelarCompraUseCase = CancelarCompraUseCase(
      compraRepository: compraRepository,
    );

    await iniciarCompraUseCase.execute(modeloId: 'm1');
    await cancelarCompraUseCase.execute();

    expect(compraRepository.sessaoAtiva, isNull);
  });
}
import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/criar_agendamento_mercado_use_case.dart';
import 'package:lista_mercado/application/usecase/criar_mercado_use_case.dart';
import 'package:lista_mercado/application/usecase/listar_agendamentos_mercado_use_case.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/entity/agendamento_mercado.dart';
import 'package:lista_mercado/domain/entity/mercado.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';
import 'package:lista_mercado/domain/port/agendamento_mercado_repository.dart';

import '../support/fake_mercado_repository.dart';

class FakeAgendamentoMercadoRepository implements AgendamentoMercadoRepository {
  final List<AgendamentoMercado> itens = [];

  @override
  Future<void> excluir(String id) async {
    itens.removeWhere((a) => a.id == id);
  }

  @override
  Future<List<AgendamentoMercado>> listarFuturos({DateTime? aPartirDe}) async {
    final limite = aPartirDe ?? DateTime.now();
    return itens
        .where((a) => !a.dataHora.isBefore(limite))
        .toList(growable: false);
  }

  @override
  Future<void> salvar(AgendamentoMercado agendamentoMercado) async {
    itens.add(agendamentoMercado);
  }
}

void main() {
  final catalogoMensagens = CatalogoMensagens();

  test('mercado rejeita nome vazio', () {
    expect(
      () => Mercado(
        catalogoMensagens: catalogoMensagens,
        id: '1',
        nome: '  ',
      ),
      throwsA(isA<AlertaException>()),
    );
  });

  test('criar mercado persiste', () async {
    final mercadoRepository = FakeMercadoRepository();
    final criarMercadoUseCase = CriarMercadoUseCase(
      catalogoMensagens: catalogoMensagens,
      mercadoRepository: mercadoRepository,
    );
    await criarMercadoUseCase.execute(nome: 'Atacadão');
    expect(await mercadoRepository.listar(), hasLength(1));
  });

  test('agendamento exige mercado ou lista', () {
    expect(
      () => AgendamentoMercado(
        catalogoMensagens: catalogoMensagens,
        id: 'a1',
        dataHora: DateTime.now().add(const Duration(days: 1)),
      ),
      throwsA(isA<AlertaException>()),
    );
  });

  test('criar agendamento lista futuros', () async {
    final agendamentoMercadoRepository = FakeAgendamentoMercadoRepository();
    final criarAgendamentoMercadoUseCase = CriarAgendamentoMercadoUseCase(
      catalogoMensagens: catalogoMensagens,
      agendamentoMercadoRepository: agendamentoMercadoRepository,
    );
    final listarAgendamentosMercadoUseCase = ListarAgendamentosMercadoUseCase(
      agendamentoMercadoRepository: agendamentoMercadoRepository,
    );
    await criarAgendamentoMercadoUseCase.execute(
      dataHora: DateTime.now().add(const Duration(days: 2)),
      mercadoTexto: 'Mercado Central',
    );
    final lista = await listarAgendamentosMercadoUseCase.execute();
    expect(lista, hasLength(1));
  });
}
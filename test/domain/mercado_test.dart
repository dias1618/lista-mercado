import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/criar_mercado_use_case.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/entity/mercado.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';

import '../support/fake_mercado_repository.dart';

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
}
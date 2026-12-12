import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/application/usecase/salvar_apelido_use_case.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';

import '../support/fake_preferencias_local.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();

  test('persiste apelido na porta local', () async {
    final preferenciasLocal = FakePreferenciasLocal();
    final salvarApelidoUseCase = SalvarApelidoUseCase(
      catalogoMensagens: catalogoMensagens,
      preferenciasLocal: preferenciasLocal,
    );

    await salvarApelidoUseCase.execute('Ana');

    expect(await preferenciasLocal.obterApelido(), 'Ana');
    expect(await preferenciasLocal.onboardingJaConcluido(), isTrue);
  });

  test('rejeita apelido vazio', () async {
    final preferenciasLocal = FakePreferenciasLocal();
    final salvarApelidoUseCase = SalvarApelidoUseCase(
      catalogoMensagens: catalogoMensagens,
      preferenciasLocal: preferenciasLocal,
    );

    expect(
      () => salvarApelidoUseCase.execute('  '),
      throwsA(isA<AlertaException>()),
    );
  });
}
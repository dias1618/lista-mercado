import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/entity/modelo_lista.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();

  test('rejeita nome de modelo vazio', () {
    expect(
      () => ModeloLista(
        catalogoMensagens: catalogoMensagens,
        id: 'm1',
        nome: '   ',
      ),
      throwsA(isA<AlertaException>()),
    );
  });

  test('aceita modelo com nome trimado', () {
    final modeloLista = ModeloLista(
      catalogoMensagens: catalogoMensagens,
      id: 'm1',
      nome: '  Feira semanal  ',
    );

    expect(modeloLista.nome, 'Feira semanal');
  });
}
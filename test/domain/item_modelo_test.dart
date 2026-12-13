import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';
import 'package:lista_mercado/domain/entity/item_modelo.dart';
import 'package:lista_mercado/domain/exception/alerta_exception.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();
  final catalogoSistema = CatalogoSistema();

  ItemModelo novoItem({
    required String produto,
    required double quantidade,
    String unidade = 'UN',
    String categoria = 'Mercearia',
    int ordemCadastro = 1,
  }) {
    return ItemModelo(
      catalogoMensagens: catalogoMensagens,
      catalogoSistema: catalogoSistema,
      produto: produto,
      quantidade: quantidade,
      unidade: unidade,
      categoria: categoria,
      ordemCadastro: ordemCadastro,
    );
  }

  test('rejeita quantidade zero', () {
    expect(
      () => novoItem(produto: 'Arroz', quantidade: 0),
      throwsA(isA<AlertaException>()),
    );
  });

  test('rejeita quantidade negativa', () {
    expect(
      () => novoItem(produto: 'Arroz', quantidade: -1),
      throwsA(isA<AlertaException>()),
    );
  });

  test('aceita unidade e categoria vazias', () {
    final itemModelo = novoItem(
      produto: 'Arroz',
      quantidade: 1,
      unidade: '   ',
      categoria: '',
    );

    expect(itemModelo.unidade, '');
    expect(itemModelo.categoria, '');
  });

  test('normaliza unidade para maiúsculas', () {
    final itemModelo = novoItem(produto: 'Arroz', quantidade: 1, unidade: 'kg');

    expect(itemModelo.unidade, 'KG');
  });

  test('aceita categoria livre', () {
    final itemModelo =
        novoItem(produto: 'Arroz', quantidade: 1, categoria: 'Eletrônicos');

    expect(itemModelo.categoria, 'Eletrônicos');
  });

  test('aceita item válido com quantidade positiva', () {
    final itemModelo = novoItem(produto: 'Feijão', quantidade: 2.5);

    expect(itemModelo.produto, 'Feijão');
    expect(itemModelo.quantidade, 2.5);
  });
}
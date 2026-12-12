import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_mensagens.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';
import 'package:lista_mercado/domain/entity/item_modelo.dart';
import 'package:lista_mercado/domain/service/ordenacao_itens.dart';
import 'package:lista_mercado/domain/value/ordenacao_itens_modo.dart';

void main() {
  final catalogoMensagens = CatalogoMensagens();
  final catalogoSistema = CatalogoSistema();
  final ordenacaoItens = OrdenacaoItens();

  List<ItemModelo> itensReferencia() => [
        ItemModelo(
          catalogoMensagens: catalogoMensagens,
          catalogoSistema: catalogoSistema,
          produto: 'Banana',
          quantidade: 1,
          unidade: 'kg',
          categoria: 'Hortifruti',
          ordemCadastro: 3,
        ),
        ItemModelo(
          catalogoMensagens: catalogoMensagens,
          catalogoSistema: catalogoSistema,
          produto: 'Leite',
          quantidade: 2,
          unidade: 'L',
          categoria: 'Laticínios',
          ordemCadastro: 1,
        ),
        ItemModelo(
          catalogoMensagens: catalogoMensagens,
          catalogoSistema: catalogoSistema,
          produto: 'Arroz',
          quantidade: 1,
          unidade: 'kg',
          categoria: 'Mercearia',
          ordemCadastro: 2,
        ),
      ];

  test('ordena por nome A–Z', () {
    final ordenados = ordenacaoItens.aplicar(
      itensReferencia(),
      OrdenacaoItensModo.nome,
    );

    expect(ordenados.map((i) => i.produto).toList(), [
      'Arroz',
      'Banana',
      'Leite',
    ]);
  });

  test('ordena por categoria e depois nome', () {
    final ordenados = ordenacaoItens.aplicar(
      itensReferencia(),
      OrdenacaoItensModo.categoria,
    );

    expect(ordenados.map((i) => i.categoria).toList(), [
      'Hortifruti',
      'Laticínios',
      'Mercearia',
    ]);
    expect(ordenados.first.produto, 'Banana');
    expect(ordenados.last.produto, 'Arroz');
  });

  test('ordena por ordem de cadastro', () {
    final ordenados = ordenacaoItens.aplicar(
      itensReferencia(),
      OrdenacaoItensModo.ordemCadastro,
    );

    expect(ordenados.map((i) => i.ordemCadastro).toList(), [1, 2, 3]);
    expect(ordenados.map((i) => i.produto).toList(), [
      'Leite',
      'Arroz',
      'Banana',
    ]);
  });
}
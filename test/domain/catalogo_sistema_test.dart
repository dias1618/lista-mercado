import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';

void main() {
  final catalogoSistema = CatalogoSistema();

  test('categorias incluem as dez opções mínimas do REQ', () {
  const esperadas = {
      'Hortifruti',
      'Carnes e frios',
      'Laticínios',
      'Mercearia',
      'Padaria',
      'Bebidas',
      'Limpeza',
      'Higiene pessoal',
      'Pet',
      'Outros',
    };

    expect(catalogoSistema.categorias.toSet(), containsAll(esperadas));
  });

  test('unidades incluem as oito opções mínimas do REQ', () {
    const esperadas = {'un', 'kg', 'g', 'L', 'ml', 'pct', 'cx', 'dz'};

    expect(catalogoSistema.unidades.toSet(), containsAll(esperadas));
  });
}
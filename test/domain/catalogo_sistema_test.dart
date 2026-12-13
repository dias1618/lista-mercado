import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/domain/catalogo/catalogo_sistema.dart';

void main() {
  final catalogoSistema = CatalogoSistema();

  test('categorias padrão para sugestão na UI', () {
    const esperadas = {
      'Hortifruti',
      'Carnes e frios',
      'Padaria',
      'Limpeza',
      'Higiene Pessoal',
      'Pet',
      'Bebidas',
      'Mercearia',
    };

    expect(catalogoSistema.categorias.toSet(), esperadas);
  });

  test('unidades padrão para sugestão na UI', () {
    expect(catalogoSistema.unidades, ['UN', 'CX']);
  });

  test('aceita unidade e categoria digitadas pelo usuário', () {
    expect(catalogoSistema.unidadeValida('kg'), isTrue);
    expect(catalogoSistema.categoriaValida('Eletrônicos'), isTrue);
    expect(catalogoSistema.normalizarUnidade('  cx '), 'CX');
  });

  test('aceita unidade ou categoria vazia (opcional)', () {
    expect(catalogoSistema.unidadeValida('   '), isTrue);
    expect(catalogoSistema.categoriaValida(''), isTrue);
  });
}
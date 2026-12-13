import 'package:flutter_test/flutter_test.dart';
import 'package:lista_mercado/presentation/util/entrada_monetaria.dart';

void main() {
  test('formatarCentavos empurra dígitos da direita', () {
    expect(EntradaMonetaria.formatarCentavos(1), '0,01');
    expect(EntradaMonetaria.formatarCentavos(12), '0,12');
    expect(EntradaMonetaria.formatarCentavos(123), '1,23');
    expect(EntradaMonetaria.formatarCentavos(412135112), '4.121.351,12');
  });

  test('interpretar lê texto mascarado', () {
    expect(EntradaMonetaria.interpretar('').valor, isNull);
    expect(EntradaMonetaria.interpretar('1,23').valor, 1.23);
    expect(EntradaMonetaria.interpretar('4.121.351,12').valor, 4121351.12);
  });
}
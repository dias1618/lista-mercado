import '../catalogo/catalogo_mensagens.dart';
import '../exception/alerta_exception.dart';

class ItemCompra {
  ItemCompra.restaurar({
    required this.id,
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
    required this.ordemCadastro,
    required this.comprado,
    this.mercado,
    this.valor,
  });

  final int id;
  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
  final int ordemCadastro;
  final bool comprado;
  final String? mercado;
  final double? valor;

  ItemCompra marcarComprado(bool valor) => ItemCompra.restaurar(
        id: id,
        produto: produto,
        quantidade: quantidade,
        unidade: unidade,
        categoria: categoria,
        ordemCadastro: ordemCadastro,
        comprado: valor,
        mercado: mercado,
        valor: this.valor,
      );

  ItemCompra comOpcionais({String? mercado, double? valor}) {
    if (valor != null && valor < 0) {
      throw AlertaException(CatalogoMensagens().valorInvalido('Valor'));
    }
    final mercadoTrim = mercado?.trim();
    return ItemCompra.restaurar(
      id: id,
      produto: produto,
      quantidade: quantidade,
      unidade: unidade,
      categoria: categoria,
      ordemCadastro: ordemCadastro,
      comprado: comprado,
      mercado: mercadoTrim != null && mercadoTrim.isEmpty ? null : mercadoTrim,
      valor: valor,
    );
  }
}
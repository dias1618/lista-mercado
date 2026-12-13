import 'item_compra.dart';

class CompraSessao {
  CompraSessao.restaurar({
    required this.id,
    required this.modeloId,
    required this.modeloNome,
    required DateTime dataCompra,
    required List<ItemCompra> itens,
  })  : dataCompra = DateTime(dataCompra.year, dataCompra.month, dataCompra.day),
        itens = List.unmodifiable(itens);

  final String id;
  final String modeloId;
  final String modeloNome;
  final DateTime dataCompra;
  final List<ItemCompra> itens;

  CompraSessao comData(DateTime novaData) {
    return CompraSessao.restaurar(
      id: id,
      modeloId: modeloId,
      modeloNome: modeloNome,
      dataCompra: novaData,
      itens: itens,
    );
  }

  CompraSessao comItens(List<ItemCompra> novosItens) {
    return CompraSessao.restaurar(
      id: id,
      modeloId: modeloId,
      modeloNome: modeloNome,
      dataCompra: dataCompra,
      itens: novosItens,
    );
  }
}

class CompraHistorico {
  CompraHistorico.restaurar({
    required this.id,
    required this.modeloNome,
    required DateTime dataCompra,
    required List<ItemCompra> itens,
    required this.precoPorItemHabilitado,
    this.valorTotalCompra,
  })  : dataCompra = DateTime(
          dataCompra.year,
          dataCompra.month,
          dataCompra.day,
          dataCompra.hour,
          dataCompra.minute,
          dataCompra.second,
          dataCompra.millisecond,
        ),
        itens = List.unmodifiable(itens);

  final String id;
  final String modeloNome;
  final DateTime dataCompra;
  final List<ItemCompra> itens;
  final bool precoPorItemHabilitado;
  final double? valorTotalCompra;
}
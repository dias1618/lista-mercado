import 'package:lista_mercado/domain/entity/compra_sessao.dart';
import 'package:lista_mercado/domain/port/compra_repository.dart';

class FakeCompraRepository implements CompraRepository {
  CompraSessao? sessaoAtiva;
  final List<CompraHistorico> historico = [];

  @override
  Future<void> limparSessao() async {
    sessaoAtiva = null;
  }

  @override
  Future<CompraSessao?> obterSessaoAtiva() async => sessaoAtiva;

  @override
  Future<void> salvarSessao(CompraSessao compraSessao) async {
    sessaoAtiva = compraSessao;
  }

  @override
  Future<List<CompraHistorico>> listarHistorico() async {
    final copia = List<CompraHistorico>.from(historico);
    copia.sort((a, b) => b.dataCompra.compareTo(a.dataCompra));
    return copia;
  }

  @override
  Future<CompraHistorico?> obterHistoricoPorId(String id) async {
    for (final compraHistorico in historico) {
      if (compraHistorico.id == id) return compraHistorico;
    }
    return null;
  }

  @override
  Future<void> salvarHistorico(CompraHistorico compraHistorico) async {
    historico.add(compraHistorico);
  }
}
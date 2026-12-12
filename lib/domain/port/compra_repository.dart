import '../entity/compra_sessao.dart';

abstract class CompraRepository {
  Future<CompraSessao?> obterSessaoAtiva();

  Future<void> salvarSessao(CompraSessao compraSessao);

  Future<void> limparSessao();

  Future<List<CompraHistorico>> listarHistorico();

  Future<CompraHistorico?> obterHistoricoPorId(String id);

  Future<void> salvarHistorico(CompraHistorico compraHistorico);
}
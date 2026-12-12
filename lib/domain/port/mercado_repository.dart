import '../entity/mercado.dart';

abstract class MercadoRepository {
  Future<List<Mercado>> listar();

  Future<Mercado?> obterPorId(String id);

  Future<void> salvar(Mercado mercado);

  Future<void> excluir(String id);
}
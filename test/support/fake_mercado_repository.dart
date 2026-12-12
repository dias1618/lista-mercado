import 'package:lista_mercado/domain/entity/mercado.dart';
import 'package:lista_mercado/domain/port/mercado_repository.dart';

class FakeMercadoRepository implements MercadoRepository {
  final Map<String, Mercado> _porId = {};

  @override
  Future<void> excluir(String id) async => _porId.remove(id);

  @override
  Future<List<Mercado>> listar() async => _porId.values.toList();

  @override
  Future<Mercado?> obterPorId(String id) async => _porId[id];

  @override
  Future<void> salvar(Mercado mercado) async => _porId[mercado.id] = mercado;
}
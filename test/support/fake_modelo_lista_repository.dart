import 'package:lista_mercado/domain/entity/item_modelo.dart';
import 'package:lista_mercado/domain/entity/modelo_lista.dart';
import 'package:lista_mercado/domain/port/modelo_lista_repository.dart';

class FakeModeloListaRepository implements ModeloListaRepository {
  final Map<String, ModeloLista> _porId = {};

  @override
  Future<List<ModeloLista>> listar() async =>
      _porId.values.toList(growable: false);

  @override
  Future<ModeloLista?> obterPorId(String id) async => _porId[id];

  @override
  Future<void> salvar(ModeloLista modeloLista) async {
    _porId[modeloLista.id] = modeloLista;
  }

  @override
  Future<void> excluir(String id) async {
    _porId.remove(id);
  }

  List<ItemModelo> itensDo(String modeloId) =>
      List<ItemModelo>.from(_porId[modeloId]?.itens ?? const []);
}
import '../entity/modelo_lista.dart';

abstract class ModeloListaRepository {
  Future<List<ModeloLista>> listar();

  Future<ModeloLista?> obterPorId(String id);

  Future<void> salvar(ModeloLista modeloLista);

  Future<void> excluir(String id);
}
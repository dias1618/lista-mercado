import 'package:uuid/uuid.dart';

import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/compra_repository.dart';
import '../../domain/port/modelo_lista_repository.dart';

class IniciarCompraUseCase {
  IniciarCompraUseCase({
    required CatalogoMensagens catalogoMensagens,
    required ModeloListaRepository modeloListaRepository,
    required CompraRepository compraRepository,
    Uuid? uuid,
  })  : _catalogoMensagens = catalogoMensagens,
        _modeloListaRepository = modeloListaRepository,
        _compraRepository = compraRepository,
        _uuid = uuid ?? const Uuid();

  final CatalogoMensagens _catalogoMensagens;
  final ModeloListaRepository _modeloListaRepository;
  final CompraRepository _compraRepository;
  final Uuid _uuid;

  Future<CompraSessao> execute({
    required String modeloId,
    bool descartarSessaoAnterior = false,
  }) async {
    final modeloLista = await _modeloListaRepository.obterPorId(modeloId);
    if (modeloLista == null) {
      throw AlertaException(_catalogoMensagens.valorInvalido('Lista'));
    }
    if (modeloLista.itens.isEmpty) {
      throw AlertaException('Adicione itens ao modelo antes de iniciar a compra.');
    }
    final sessaoExistente = await _compraRepository.obterSessaoAtiva();
    if (sessaoExistente != null) {
      if (sessaoExistente.modeloId == modeloId && !descartarSessaoAnterior) {
        return sessaoExistente;
      }
      if (!descartarSessaoAnterior) {
        throw AlertaException(
          'Já há uma compra em andamento em "${sessaoExistente.modeloNome}". '
          'Conclua, cancele ou inicie uma nova substituindo a anterior.',
        );
      }
      await _compraRepository.limparSessao();
    }
    var indice = 0;
    final itens = modeloLista.itens
        .map(
          (item) => ItemCompra.restaurar(
            id: ++indice,
            produto: item.produto,
            quantidade: item.quantidade,
            unidade: item.unidade,
            categoria: item.categoria,
            ordemCadastro: item.ordemCadastro,
            comprado: false,
          ),
        )
        .toList();
    final sessao = CompraSessao.restaurar(
      id: _uuid.v4(),
      modeloId: modeloLista.id,
      modeloNome: modeloLista.nome,
      dataCompra: DateTime.now(),
      itens: itens,
    );
    await _compraRepository.salvarSessao(sessao);
    final recuperada = await _compraRepository.obterSessaoAtiva();
    return recuperada ?? sessao;
  }
}
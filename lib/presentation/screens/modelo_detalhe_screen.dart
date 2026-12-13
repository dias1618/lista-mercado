import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/item_modelo.dart';
import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/dialogo_adicionar_item.dart';
import '../widgets/empty_state.dart';
import '../widgets/item_modelo_linha.dart';
import '../widgets/ordenacao_chips_bar.dart';
import '../widgets/sticky_action_bar.dart';

class ModeloDetalheScreen extends ConsumerStatefulWidget {
  const ModeloDetalheScreen({super.key, required this.modeloId});

  final String modeloId;

  @override
  ConsumerState<ModeloDetalheScreen> createState() =>
      _ModeloDetalheScreenState();
}

class _ModeloDetalheScreenState extends ConsumerState<ModeloDetalheScreen> {
  ModeloLista? _modeloLista;
  CompraSessao? _compraSessaoAtiva;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() => _carregando = true);
    final modelo =
        await ref.read(obterModeloListaUseCaseProvider).execute(widget.modeloId);
    final compraSessaoAtiva =
        await ref.read(obterCompraSessaoAtivaUseCaseProvider).execute();
    if (mounted) {
      setState(() {
        _modeloLista = modelo;
        _compraSessaoAtiva = compraSessaoAtiva;
        _carregando = false;
      });
    }
  }

  Future<void> _abrirTelaCompra() async {
    if (!mounted) return;
    await context.push('/compra');
    if (!mounted) return;
    await _carregar();
  }

  Future<void> _iniciarCompra({required bool descartarSessaoAnterior}) async {
    try {
      await ref.read(iniciarCompraUseCaseProvider).execute(
            modeloId: widget.modeloId,
            descartarSessaoAnterior: descartarSessaoAnterior,
          );
      notificarCompraSessaoAlterada(ref);
      await _abrirTelaCompra();
    } on AlertaException catch (e) {
      if (!mounted) return;
      final compraSessaoAtiva =
          await ref.read(obterCompraSessaoAtivaUseCaseProvider).execute();
      if (!mounted) return;
      if (compraSessaoAtiva != null &&
          compraSessaoAtiva.modeloId != widget.modeloId) {
        final substituir = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.raioSheet),
            ),
            title: const Text('Compra em outra lista'),
            content: Text(
              'Há uma compra salva em "${compraSessaoAtiva.modeloNome}". '
              'O que deseja fazer?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Ir para ela'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Substituir'),
              ),
            ],
          ),
        );
        if (!mounted) return;
        if (substituir == true) {
          await _iniciarCompra(descartarSessaoAnterior: true);
        } else if (substituir == false) {
          await _abrirTelaCompra();
        }
        return;
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _confirmarNovaCompra() async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Começar compra do zero?'),
        content: const Text(
          'O progresso salvo nesta lista será descartado e os itens '
          'voltarão a partir do modelo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Manter atual'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Nova compra'),
          ),
        ],
      ),
    );
    if (confirmado == true) {
      await _iniciarCompra(descartarSessaoAnterior: true);
    }
  }

  Widget _conteudoBarraCompra(ModeloLista modeloLista) {
    final compraSessaoAtiva = _compraSessaoAtiva;
    final destaLista = compraSessaoAtiva != null &&
        compraSessaoAtiva.modeloId == modeloLista.id;
    if (destaLista) {
      final comprados = compraSessaoAtiva.itens
          .where((itemCompra) => itemCompra.comprado)
          .length;
      return BarraCompraSalvaNoModelo(
        itensMarcados: comprados,
        totalItens: compraSessaoAtiva.itens.length,
        onContinuar: _abrirTelaCompra,
        onRecomecar: _confirmarNovaCompra,
      );
    }
    final total = modeloLista.itens.length;
    return StickyActionBar(
      textoAuxiliar: total == 0
          ? null
          : '$total ${total == 1 ? 'item pronto' : 'itens prontos'} para comprar',
      child: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: modeloLista.itens.isEmpty
              ? null
              : () => _iniciarCompra(descartarSessaoAnterior: false),
          child: const Text('Iniciar compra'),
        ),
      ),
    );
  }

  Future<void> _renomear() async {
    final modeloLista = _modeloLista;
    if (modeloLista == null) return;
    final controller = TextEditingController(text: modeloLista.nome);
    final novoNome = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Renomear lista'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Nome'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (novoNome == null) return;
    try {
      await ref.read(renomearModeloListaUseCaseProvider).execute(
            id: modeloLista.id,
            novoNome: novoNome,
          );
      await _carregar();
    } on AlertaException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _excluir() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Excluir lista'),
        content: const Text('Esta ação não pode ser desfeita. Deseja excluir?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmar != true) return;
    await ref.read(excluirModeloListaUseCaseProvider).execute(widget.modeloId);
    if (mounted) context.pop();
  }

  Future<void> _adicionarItem() async {
    final catalogoSistema = ref.read(catalogoSistemaProvider);
    final preferenciasApp = ref.read(preferenciasAppProvider);

    final resultado = await showDialog<ResultadoDialogoItem>(
      context: context,
      builder: (context) => DialogoAdicionarItem(
        titulo: 'Adicionar item',
        textoConfirmar: 'Adicionar',
        preferenciasApp: preferenciasApp,
        unidadesSugestao: catalogoSistema.unidades,
        categoriasSugestao: catalogoSistema.categorias,
      ),
    );

    if (resultado == null) return;

    try {
      await ref.read(adicionarItemModeloUseCaseProvider).execute(
            modeloId: widget.modeloId,
            produto: resultado.produto,
            quantidade: resultado.quantidade,
            unidade: unidadeParaGravacao(
              unidadeEscolhida: resultado.unidade,
              preferenciasApp: preferenciasApp,
            ),
            categoria: categoriaParaGravacao(
              categoriaEscolhida: resultado.categoria,
              preferenciasApp: preferenciasApp,
            ),
          );
      await _carregar();
    } on AlertaException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _editarItem(ItemModelo itemModelo) async {
    final catalogoSistema = ref.read(catalogoSistemaProvider);
    final preferenciasApp = ref.read(preferenciasAppProvider);

    final resultado = await showDialog<ResultadoDialogoItem>(
      context: context,
      builder: (context) => DialogoAdicionarItem(
        titulo: 'Editar item',
        textoConfirmar: 'Salvar',
        preferenciasApp: preferenciasApp,
        unidadesSugestao: catalogoSistema.unidades,
        categoriasSugestao: catalogoSistema.categorias,
        dadosIniciais: DadosIniciaisDialogoItem(
          produto: itemModelo.produto,
          quantidade: itemModelo.quantidade,
          unidade: itemModelo.unidade,
          categoria: itemModelo.categoria,
        ),
      ),
    );

    if (resultado == null) return;

    try {
      await ref.read(atualizarItemModeloUseCaseProvider).execute(
            modeloId: widget.modeloId,
            ordemCadastro: itemModelo.ordemCadastro,
            produto: resultado.produto,
            quantidade: resultado.quantidade,
            unidade: unidadeParaGravacao(
              unidadeEscolhida: resultado.unidade,
              preferenciasApp: preferenciasApp,
            ),
            categoria: categoriaParaGravacao(
              categoriaEscolhida: resultado.categoria,
              preferenciasApp: preferenciasApp,
            ),
          );
      await _carregar();
    } on AlertaException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _removerItem(ItemModelo itemModelo) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Remover item'),
        content: Text(
          'Remover "${itemModelo.produto}" desta lista?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );
    if (confirmar != true) return;

    try {
      await ref.read(removerItemModeloUseCaseProvider).execute(
            modeloId: widget.modeloId,
            ordemCadastro: itemModelo.ordemCadastro,
          );
      await _carregar();
    } on AlertaException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Widget? _fabAdicionar(bool layoutLargo) {
    if (layoutLargo) return null;
    return FloatingActionButton(
      onPressed: _adicionarItem,
      child: const Icon(Icons.add),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const AppShell(
        title: 'Lista',
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final modeloLista = _modeloLista;
    if (modeloLista == null) {
      return const AppShell(
        title: 'Lista',
        body: Center(child: Text('Lista não encontrada')),
      );
    }

    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final modo = ref.watch(ordenacaoModoProvider);
    final itens = ref.read(ordenacaoItensProvider).aplicar(modeloLista.itens, modo);
    final layoutLargo =
        MediaQuery.sizeOf(context).width >= AppTheme.breakpointLargo;

    return AppShell(
      title: modeloLista.nome,
      actions: [
        PopupMenuButton<String>(
          onSelected: (acao) {
            switch (acao) {
              case 'renomear':
                _renomear();
              case 'excluir':
                _excluir();
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'renomear', child: Text('Renomear')),
            PopupMenuItem(
              value: 'excluir',
              child: Text(
                'Excluir',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
        ),
      ],
      floatingActionButton: _fabAdicionar(layoutLargo),
      bottomNavigationBar: _conteudoBarraCompra(modeloLista),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (layoutLargo)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.paddingPagina,
                AppTheme.paddingPagina,
                AppTheme.paddingPagina,
                0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  onPressed: _adicionarItem,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar item'),
                ),
              ),
            ),
          OrdenacaoChipsBar(
            controlePorCategoria: preferenciasApp.controlePorCategoria,
          ),
          Expanded(
            child: itens.isEmpty
                ? EmptyState(
                    icon: Icons.shopping_basket_outlined,
                    titulo: 'Lista vazia',
                    mensagem: 'Adicione o que você costuma comprar',
                    acaoRotulo: 'Adicionar item',
                    onAcao: _adicionarItem,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemCount: itens.length,
                    itemBuilder: (context, index) {
                      final item = itens[index];
                      return Dismissible(
                        key: ValueKey(item.ordemCadastro),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppTheme.paddingPagina,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.error,
                            borderRadius:
                                BorderRadius.circular(AppTheme.raioCard),
                          ),
                          child: const Icon(
                            Icons.delete_outline,
                            color: Colors.white,
                          ),
                        ),
                        confirmDismiss: (_) async {
                          final confirmar = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Remover item'),
                              content: Text(
                                'Remover "${item.produto}" desta lista?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('Cancelar'),
                                ),
                                FilledButton(
                                  onPressed: () =>
                                      Navigator.pop(context, true),
                                  child: const Text('Remover'),
                                ),
                              ],
                            ),
                          );
                          return confirmar == true;
                        },
                        onDismissed: (_) async {
                          try {
                            await ref
                                .read(removerItemModeloUseCaseProvider)
                                .execute(
                                  modeloId: widget.modeloId,
                                  ordemCadastro: item.ordemCadastro,
                                );
                            await _carregar();
                          } on AlertaException catch (e) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.mensagem)),
                            );
                            await _carregar();
                          }
                        },
                        child: ItemModeloLinha(
                          itemModelo: item,
                          preferenciasApp: preferenciasApp,
                          onEditar: () => _editarItem(item),
                          onRemover: () => _removerItem(item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
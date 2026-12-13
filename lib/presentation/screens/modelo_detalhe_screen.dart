import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/item_modelo.dart';
import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/value/ordenacao_itens_modo.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/dialogo_adicionar_item.dart';

class ModeloDetalheScreen extends ConsumerStatefulWidget {
  const ModeloDetalheScreen({super.key, required this.modeloId});

  final String modeloId;

  @override
  ConsumerState<ModeloDetalheScreen> createState() =>
      _ModeloDetalheScreenState();
}

class _ModeloDetalheScreenState extends ConsumerState<ModeloDetalheScreen> {
  ModeloLista? _modeloLista;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() => _carregando = true);
    final modelo = await ref
        .read(modeloListaRepositoryProvider)
        .obterPorId(widget.modeloId);
    if (mounted) {
      setState(() {
        _modeloLista = modelo;
        _carregando = false;
      });
    }
  }

  Future<void> _renomear() async {
    final modeloLista = _modeloLista;
    if (modeloLista == null) return;
    final controller = TextEditingController(text: modeloLista.nome);
    final novoNome = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<void> _excluir() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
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
    if (mounted) Navigator.pop(context);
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.mensagem)),
        );
      }
    }
  }

  Future<void> _removerItem(ItemModelo itemModelo) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.mensagem)),
        );
      }
    }
  }

  Widget _chipOrdenacao(OrdenacaoItensModo modo, String rotulo) {
    final selecionado = ref.watch(ordenacaoModoProvider) == modo;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(rotulo),
        selected: selecionado,
        onSelected: (_) =>
            ref.read(ordenacaoModoProvider.notifier).state = modo,
      ),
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
    final itens = ref
        .read(ordenacaoItensProvider)
        .aplicar(modeloLista.itens, modo);

    return AppShell(
      title: modeloLista.nome,
      actions: [
        IconButton(onPressed: _renomear, icon: const Icon(Icons.edit_outlined)),
        IconButton(onPressed: _excluir, icon: const Icon(Icons.delete_outline)),
      ],
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarItem,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: FilledButton(
            onPressed: modeloLista.itens.isEmpty
                ? null
                : () async {
                    try {
                      await ref
                          .read(iniciarCompraUseCaseProvider)
                          .execute(modeloId: modeloLista.id);
                      if (context.mounted) context.push('/compra');
                    } on AlertaException catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.mensagem)),
                        );
                      }
                    }
                  },
            child: const Text('Iniciar compra'),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                _chipOrdenacao(OrdenacaoItensModo.nome, 'Nome'),
                if (preferenciasApp.controlePorCategoria)
                  _chipOrdenacao(OrdenacaoItensModo.categoria, 'Categoria'),
                _chipOrdenacao(OrdenacaoItensModo.ordemCadastro, 'Ordem'),
              ],
            ),
          ),
          Expanded(
            child: itens.isEmpty
                ? const Center(
                    child: Text('Adicione itens ao seu modelo'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: itens.length,
                    itemBuilder: (context, index) {
                      final item = itens[index];
                      return Dismissible(
                        key: ValueKey(item.ordemCadastro),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(12),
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
                        child: Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            onTap: () => _editarItem(item),
                            title: Text(item.produto),
                            subtitle: Text(
                              rotuloDetalheItem(
                                quantidade: item.quantidade,
                                unidade: item.unidade,
                                categoria: item.categoria,
                                preferenciasApp: preferenciasApp,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Editar',
                                  onPressed: () => _editarItem(item),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Remover',
                                  onPressed: () => _removerItem(item),
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red.shade400,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
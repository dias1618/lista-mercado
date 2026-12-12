import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/value/ordenacao_itens_modo.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';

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
    final produtoController = TextEditingController();
    final quantidadeController = TextEditingController(text: '1');
    final catalogoSistema = ref.read(catalogoSistemaProvider);
    final preferenciasApp = ref.read(preferenciasAppProvider);
    var unidade = catalogoSistema.unidades.first;
    var categoria = catalogoSistema.categorias.first;

    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setLocal) => AlertDialog(
          title: const Text('Adicionar item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: produtoController,
                  decoration: const InputDecoration(labelText: 'Produto'),
                ),
                TextField(
                  controller: quantidadeController,
                  decoration: const InputDecoration(labelText: 'Quantidade'),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                ),
                if (preferenciasApp.controlePorUnidades)
                  DropdownButtonFormField<String>(
                    initialValue: unidade,
                    decoration: const InputDecoration(labelText: 'Unidade'),
                    items: catalogoSistema.unidades
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (v) => setLocal(() => unidade = v ?? unidade),
                  ),
                if (preferenciasApp.controlePorCategoria)
                  DropdownButtonFormField<String>(
                    initialValue: categoria,
                    decoration: const InputDecoration(labelText: 'Categoria'),
                    items: catalogoSistema.categorias
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setLocal(() => categoria = v ?? categoria),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Adicionar'),
            ),
          ],
        ),
      ),
    );

    if (salvar != true) return;
    final quantidade = double.tryParse(
          quantidadeController.text.replaceAll(',', '.'),
        ) ??
        0;
    try {
      await ref.read(adicionarItemModeloUseCaseProvider).execute(
            modeloId: widget.modeloId,
            produto: produtoController.text,
            quantidade: quantidade,
            unidade: unidadeParaGravacao(
              unidadeEscolhida: unidade,
              preferenciasApp: preferenciasApp,
            ),
            categoria: categoriaParaGravacao(
              categoriaEscolhida: categoria,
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
                      return Card(
                        child: ListTile(
                          title: Text(item.produto),
                          subtitle: Text(
                            rotuloDetalheItem(
                              quantidade: item.quantidade,
                              unidade: item.unidade,
                              categoria: item.categoria,
                              preferenciasApp: preferenciasApp,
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
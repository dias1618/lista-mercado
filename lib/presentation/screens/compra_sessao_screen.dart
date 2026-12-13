import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/preferencias_app.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/value/ordenacao_itens_modo.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/dialogo_adicionar_item.dart';

String _formatarData(DateTime data) {
  final d = data.day.toString().padLeft(2, '0');
  final m = data.month.toString().padLeft(2, '0');
  return '$d/$m/${data.year}';
}

class CompraSessaoScreen extends ConsumerStatefulWidget {
  const CompraSessaoScreen({super.key});

  @override
  ConsumerState<CompraSessaoScreen> createState() => _CompraSessaoScreenState();
}

class _CompraSessaoScreenState extends ConsumerState<CompraSessaoScreen> {
  CompraSessao? _sessao;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() => _carregando = true);
    final sessao =
        await ref.read(compraRepositoryProvider).obterSessaoAtiva();
    if (mounted) {
      setState(() {
        _sessao = sessao;
        _carregando = false;
      });
    }
  }

  Future<void> _alterarData() async {
    final sessao = _sessao;
    if (sessao == null) return;
    final escolhida = await showDatePicker(
      context: context,
      initialDate: sessao.dataCompra,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (escolhida == null) return;
    await ref.read(atualizarDataCompraUseCaseProvider).execute(escolhida);
    await _carregar();
  }

  Future<void> _toggleComprado(int itemId, bool valor) async {
    await ref
        .read(atualizarItemCompraUseCaseProvider)
        .execute(itemId: itemId, comprado: valor);
    await _carregar();
  }

  String _quantidadeRotulo(
    ItemCompra itemCompra,
    PreferenciasApp preferenciasApp,
  ) {
    return rotuloQuantidadeUnidade(
      quantidade: itemCompra.quantidade,
      unidade: itemCompra.unidade,
      preferenciasApp: preferenciasApp,
    );
  }

  Future<void> _editarValorCompra(int itemId, double? valorAtual) async {
    final valorController = TextEditingController(
      text: valorAtual != null ? valorAtual.toStringAsFixed(2) : '',
    );
    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Valor pago nesta compra'),
        content: TextField(
          controller: valorController,
          decoration: const InputDecoration(
            labelText: 'Valor (R\$)',
            helperText: 'Só vale para esta compra, não altera o modelo.',
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (salvar != true) return;
    final vazio = valorController.text.trim().isEmpty;
    final valorNum = vazio
        ? null
        : double.tryParse(valorController.text.replaceAll(',', '.'));
    try {
      await ref.read(atualizarItemCompraUseCaseProvider).execute(
            itemId: itemId,
            valor: valorNum,
            limparValor: vazio,
          );
      await _carregar();
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<void> _removerItemCompra(ItemCompra itemCompra) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remover item'),
        content: Text(
          'Remover "${itemCompra.produto}" só desta compra?',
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
    await ref.read(removerItemCompraUseCaseProvider).execute(itemCompra.id);
    await _carregar();
  }

  Future<void> _adicionarProdutoFaltante() async {
    final catalogoSistema = ref.read(catalogoSistemaProvider);
    final preferenciasApp = ref.read(preferenciasAppProvider);
    final resultado = await showDialog<ResultadoDialogoItem>(
      context: context,
      builder: (context) => DialogoAdicionarItem(
        titulo: 'Produto faltante',
        textoConfirmar: 'Adicionar',
        preferenciasApp: preferenciasApp,
        unidadesSugestao: catalogoSistema.unidades,
        categoriasSugestao: catalogoSistema.categorias,
        autofocusProduto: true,
      ),
    );
    if (resultado == null) return;

    try {
      await ref.read(adicionarItemCompraUseCaseProvider).execute(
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

  Future<({bool cancelou, double? valor})> _solicitarValorTotalCompra() async {
    final valorController = TextEditingController();
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Valor total da compra'),
        content: TextField(
          controller: valorController,
          decoration: const InputDecoration(
            labelText: 'Total pago (R\$)',
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Concluir'),
          ),
        ],
      ),
    );
    if (confirmado != true) {
      return (cancelou: true, valor: null);
    }
    final texto = valorController.text.trim();
    if (texto.isEmpty) {
      return (cancelou: false, valor: null);
    }
    return (
      cancelou: false,
      valor: double.tryParse(texto.replaceAll(',', '.')),
    );
  }

  Future<void> _cancelarCompra() async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancelar compra?'),
        content: const Text(
          'O progresso salvo será apagado. Você poderá iniciar uma nova compra depois.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Voltar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancelar compra'),
          ),
        ],
      ),
    );
    if (confirmado != true) return;
    try {
      await ref.read(cancelarCompraUseCaseProvider).execute();
      notificarCompraSessaoAlterada(ref);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Compra cancelada.')),
        );
        context.go('/listas');
      }
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<void> _concluir() async {
    final preferenciasApp = ref.read(preferenciasAppProvider);
    double? valorTotalCompra;
    try {
      if (preferenciasApp.valorTotalAoConcluir) {
        final resultado = await _solicitarValorTotalCompra();
        if (resultado.cancelou) return;
        valorTotalCompra = resultado.valor;
      }
      await ref.read(concluirCompraUseCaseProvider).execute(
            precoPorItemHabilitado: preferenciasApp.precoNaCompra,
            valorTotalCompra: valorTotalCompra,
          );
      notificarCompraSessaoAlterada(ref);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Compra registrada no histórico.')),
        );
        context.go('/historico');
      }
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  List<ItemCompra> _itensOrdenados() {
    final sessao = _sessao!;
    final modo = ref.watch(ordenacaoModoProvider);
  final copia = List<ItemCompra>.from(sessao.itens);
    copia.sort((a, b) {
      switch (modo) {
        case OrdenacaoItensModo.nome:
          return a.produto.toLowerCase().compareTo(b.produto.toLowerCase());
        case OrdenacaoItensModo.categoria:
          final c =
              a.categoria.toLowerCase().compareTo(b.categoria.toLowerCase());
          if (c != 0) return c;
          return a.produto.toLowerCase().compareTo(b.produto.toLowerCase());
        case OrdenacaoItensModo.ordemCadastro:
          return a.ordemCadastro.compareTo(b.ordemCadastro);
      }
    });
    return copia;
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
        title: 'Compra',
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (_sessao == null) {
      return AppShell(
        title: 'Compra',
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Nenhuma compra em andamento.'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.go('/listas'),
                child: const Text('Ir para listas'),
              ),
            ],
          ),
        ),
      );
    }

    final sessao = _sessao!;
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final itens = _itensOrdenados();

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) notificarCompraSessaoAlterada(ref);
      },
      child: AppShell(
      title: sessao.modeloNome,
      actions: [
        IconButton(
          tooltip: 'Cancelar compra',
          onPressed: _cancelarCompra,
          icon: const Icon(Icons.close),
        ),
      ],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _adicionarProdutoFaltante,
        icon: const Icon(Icons.add),
        label: const Text('Produto'),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: FilledButton(
            onPressed: _concluir,
            child: const Text('Concluir compra'),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            title: const Text('Data da compra'),
            subtitle: Text(_formatarData(sessao.dataCompra)),
            trailing: const Icon(Icons.calendar_today),
            onTap: _alterarData,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: itens.length,
              itemBuilder: (context, index) {
                final item = itens[index];
                final nomeEstilo = Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      decoration:
                          item.comprado ? TextDecoration.lineThrough : null,
                      decorationThickness: 2,
                      color: item.comprado
                          ? Colors.grey.shade600
                          : AppTheme.primarioEscuro,
                    );
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () =>
                              _toggleComprado(item.id, !item.comprado),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(4, 12, 8, 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                IgnorePointer(
                                  child: Checkbox(
                                    value: item.comprado,
                                    activeColor: AppTheme.primario,
                                    onChanged: (_) {},
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.produto,
                                              style: nomeEstilo,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            _quantidadeRotulo(
                                              item,
                                              preferenciasApp,
                                            ),
                                            style: const TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.primario,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (preferenciasApp
                                          .controlePorCategoria) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          item.categoria,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                      if (preferenciasApp.precoNaCompra &&
                                          item.valor != null) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          'R\$ ${item.valor!.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: AppTheme.primario,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (preferenciasApp.precoNaCompra)
                          IconButton(
                            tooltip: 'Lançar valor',
                            onPressed: () =>
                                _editarValorCompra(item.id, item.valor),
                            icon: Icon(
                              Icons.payments_outlined,
                              color: item.valor != null
                                  ? AppTheme.primario
                                  : Colors.grey.shade500,
                            ),
                          ),
                        IconButton(
                          tooltip: 'Remover desta compra',
                          onPressed: () => _removerItemCompra(item),
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: Colors.red.shade400,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      ),
    );
  }
}
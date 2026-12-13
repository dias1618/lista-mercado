import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/preferencias_app.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';
import '../util/entrada_monetaria.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';
import '../widgets/dialogo_adicionar_item.dart';
import '../widgets/dialogo_entrada_monetaria.dart';
import '../widgets/empty_state.dart';
import '../widgets/ordenacao_chips_bar.dart';
import '../widgets/sticky_action_bar.dart';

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
  bool _carregandoInicial = true;

  @override
  void initState() {
    super.initState();
    _carregarInicial();
  }

  Future<void> _carregarInicial() async {
    setState(() => _carregandoInicial = true);
    final sessao =
        await ref.read(obterCompraSessaoAtivaUseCaseProvider).execute();
    if (mounted) {
      setState(() {
        _sessao = sessao;
        _carregandoInicial = false;
      });
    }
  }

  Future<void> _atualizarSessaoLocal() async {
    final sessao =
        await ref.read(obterCompraSessaoAtivaUseCaseProvider).execute();
    if (mounted) {
      setState(() => _sessao = sessao);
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
    await _atualizarSessaoLocal();
    notificarCompraSessaoAlterada(ref);
  }

  Future<void> _toggleComprado(int itemId, bool valor) async {
    final sessaoAnterior = _sessao;
    if (sessaoAnterior == null) return;

    final itensAtualizados = sessaoAnterior.itens
        .map(
          (item) =>
              item.id == itemId ? item.marcarComprado(valor) : item,
        )
        .toList(growable: false);
    setState(() => _sessao = sessaoAnterior.comItens(itensAtualizados));

    try {
      await ref.read(atualizarItemCompraUseCaseProvider).execute(
            itemId: itemId,
            comprado: valor,
          );
      await _atualizarSessaoLocal();
      notificarCompraSessaoAlterada(ref);
    } on AlertaException catch (e) {
      if (mounted) {
        setState(() => _sessao = sessaoAnterior);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.mensagem)),
        );
      }
    }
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
    final resultadoDialogo = await showDialog<ResultadoDialogoMonetario>(
      context: context,
      builder: (context) => DialogoEntradaMonetaria(
        titulo: 'Valor pago nesta compra',
        rotulo: 'Valor (R\$)',
        valorInicial: valorAtual,
        textoHelper: 'Só vale para esta compra, não altera o modelo.',
      ),
    );
    if (!mounted || resultadoDialogo == null || !resultadoDialogo.confirmado) {
      return;
    }
    final valorNum = resultadoDialogo.valor;
    final limparValor = valorNum == null;
    try {
      await ref.read(atualizarItemCompraUseCaseProvider).execute(
            itemId: itemId,
            valor: valorNum,
            limparValor: limparValor,
          );
      await _atualizarSessaoLocal();
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensagem)));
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
    await _atualizarSessaoLocal();
    notificarCompraSessaoAlterada(ref);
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
      await _atualizarSessaoLocal();
      notificarCompraSessaoAlterada(ref);
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<({bool cancelou, double? valor})> _solicitarValorTotalCompra() async {
    final resultadoDialogo = await showDialog<ResultadoDialogoMonetario>(
      context: context,
      builder: (context) => const DialogoEntradaMonetaria(
        titulo: 'Valor total da compra',
        rotulo: 'Total pago (R\$)',
        textoConfirmar: 'Concluir',
      ),
    );
    if (resultadoDialogo == null || !resultadoDialogo.confirmado) {
      return (cancelou: true, valor: null);
    }
    return (cancelou: false, valor: resultadoDialogo.valor);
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
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensagem)));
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
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Widget _resumoSessao(CompraSessao sessao) {
    final comprados =
        sessao.itens.where((itemCompra) => itemCompra.comprado).length;
    final total = sessao.itens.length;
    final progresso = total == 0 ? 0.0 : comprados / total;
    return AppSurfaceCard(
      onTap: _alterarData,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Data da compra',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.neutro,
                          ),
                    ),
                    Text(
                      _formatarData(sessao.dataCompra),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.calendar_today, color: AppTheme.primario),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progresso,
                    minHeight: 6,
                    backgroundColor: AppTheme.containerPrimario,
                    color: AppTheme.primario,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$comprados/$total',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primarioEscuro,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget? _fabAdicionar(bool layoutLargo) {
    if (layoutLargo) return null;
    return FloatingActionButton.extended(
      onPressed: _adicionarProdutoFaltante,
      icon: const Icon(Icons.add),
      label: const Text('Produto'),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_carregandoInicial) {
      return const AppShell(
        title: 'Compra',
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (_sessao == null) {
      return AppShell(
        title: 'Compra',
        body: EmptyState(
          icon: Icons.shopping_cart_outlined,
          titulo: 'Nenhuma compra em andamento',
          mensagem: 'Inicie uma compra a partir de uma lista',
          acaoRotulo: 'Ir para listas',
          onAcao: () => context.go('/listas'),
        ),
      );
    }

    final sessao = _sessao!;
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final modo = ref.watch(ordenacaoModoProvider);
    final itens = ref.read(ordenacaoItensProvider).aplicarItensCompra(
          sessao.itens,
          modo,
        );
    final layoutLargo =
        MediaQuery.sizeOf(context).width >= AppTheme.breakpointLargo;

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
        floatingActionButton: _fabAdicionar(layoutLargo),
        bottomNavigationBar: StickyActionBar(
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _concluir,
              child: const Text('Concluir compra'),
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _resumoSessao(sessao),
            if (layoutLargo)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppTheme.paddingPagina,
                  0,
                  AppTheme.paddingPagina,
                  AppTheme.espacoSecao,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _adicionarProdutoFaltante,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar produto'),
                  ),
                ),
              ),
            OrdenacaoChipsBar(
              controlePorCategoria: preferenciasApp.controlePorCategoria,
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: itens.length,
                itemBuilder: (context, index) {
                  final item = itens[index];
                  final nomeEstilo =
                      Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            decoration: item.comprado
                                ? TextDecoration.lineThrough
                                : null,
                            decorationThickness: 2,
                            color: item.comprado
                                ? AppTheme.neutro
                                : AppTheme.primarioEscuro,
                          );
                  return AppSurfaceCard(
                    margin: const EdgeInsets.only(
                      left: AppTheme.paddingPagina,
                      right: AppTheme.paddingPagina,
                      bottom: AppTheme.espacoSecao,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () =>
                                _toggleComprado(item.id, !item.comprado),
                            borderRadius:
                                BorderRadius.circular(AppTheme.raioCard),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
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
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: AppTheme.neutro,
                                                ),
                                          ),
                                        ],
                                        if (preferenciasApp.precoNaCompra &&
                                            item.valor != null) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            EntradaMonetaria.exibirReais(item.valor!),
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
                                  : AppTheme.neutroClaro,
                            ),
                          ),
                        IconButton(
                          tooltip: 'Remover desta compra',
                          onPressed: () => _removerItemCompra(item),
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: Theme.of(context).colorScheme.error,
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
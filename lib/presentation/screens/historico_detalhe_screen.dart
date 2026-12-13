import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entity/compra_sessao.dart';
import '../../domain/entity/item_compra.dart';
import '../../domain/entity/preferencias_app.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';
import '../util/entrada_monetaria.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';
import '../widgets/page_section_header.dart';

class HistoricoDetalheScreen extends ConsumerStatefulWidget {
  const HistoricoDetalheScreen({super.key, required this.historicoId});

  final String historicoId;

  @override
  ConsumerState<HistoricoDetalheScreen> createState() =>
      _HistoricoDetalheScreenState();
}

class _HistoricoDetalheScreenState extends ConsumerState<HistoricoDetalheScreen> {
  CompraHistorico? _registro;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final registro = await ref
        .read(obterHistoricoCompraUseCaseProvider)
        .execute(widget.historicoId);
    if (!mounted) return;
    setState(() {
      _registro = registro;
      _carregando = false;
    });
  }

  String _quantidadeRotulo(ItemCompra item, PreferenciasApp preferenciasApp) {
    return rotuloQuantidadeUnidade(
      quantidade: item.quantidade,
      unidade: item.unidade,
      preferenciasApp: preferenciasApp,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const AppShell(
        title: 'Detalhe',
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final registro = _registro;
    if (registro == null) {
      return const AppShell(
        title: 'Detalhe',
        body: Center(child: Text('Registro não encontrado')),
      );
    }
    final textTheme = Theme.of(context).textTheme;
    final comprados =
        registro.itens.where((itemCompra) => itemCompra.comprado).length;

    return AppShell(
      title: registro.modeloNome,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(registro.modeloNome, style: textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  formatarDataHoraCompra(registro.dataCompra),
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                ),
                const SizedBox(height: 4),
                Text(
                  '$comprados/${registro.itens.length} itens comprados',
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                ),
                if (registro.valorTotalCompra != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    'Total ${EntradaMonetaria.exibirReais(registro.valorTotalCompra!)}',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primarioEscuro,
                    ),
                  ),
                ],
              ],
            ),
          ),
          PageSectionHeader(
            rotulo: 'Itens',
            padding: const EdgeInsets.fromLTRB(
              AppTheme.paddingPagina,
              AppTheme.espacoSecao,
              AppTheme.paddingPagina,
              AppTheme.espacoSecao,
            ),
          ),
          ...registro.itens.map(
            (item) => _linhaItemHistorico(
              context: context,
              item: item,
              registro: registro,
              preferenciasApp: preferenciasApp,
              quantidadeRotulo: _quantidadeRotulo(item, preferenciasApp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _linhaItemHistorico({
    required BuildContext context,
    required ItemCompra item,
    required CompraHistorico registro,
    required PreferenciasApp preferenciasApp,
    required String quantidadeRotulo,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final nomeEstilo = textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      decoration: item.comprado ? null : TextDecoration.lineThrough,
      decorationThickness: 2,
      color: item.comprado ? AppTheme.primarioEscuro : AppTheme.neutro,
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
          Icon(
            item.comprado ? Icons.check_circle : Icons.radio_button_unchecked,
            color: item.comprado ? AppTheme.primario : AppTheme.neutroClaro,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                      quantidadeRotulo,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primario,
                      ),
                    ),
                  ],
                ),
                if (preferenciasApp.controlePorCategoria &&
                    item.categoria.trim().isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.categoria,
                    style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                  ),
                ],
                if (item.mercado != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.mercado!,
                    style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                  ),
                ],
                if (registro.precoPorItemHabilitado && item.valor != null) ...[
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
    );
  }
}
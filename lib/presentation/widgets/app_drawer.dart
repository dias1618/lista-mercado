import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';

/// Painel de navegação compartilhado (drawer mobile ou barra fixa na web).
class AppNavigationPanel extends ConsumerWidget {
  const AppNavigationPanel({
    super.key,
    this.fechaDrawer,
  });

  /// Quando definido, fecha o drawer modal após navegar.
  final VoidCallback? fechaDrawer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final apelido = ref.watch(apelidoProvider);
    final rotaAtual = GoRouterState.of(context).matchedLocation;
    final compraAsync = ref.watch(compraSessaoAtivaProvider);
    final compraSessao = compraAsync.value;

    return ColoredBox(
      color: AppTheme.superficieElevada,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CabecalhoDrawer(apelido: apelido),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _ItemNav(
                    rotulo: 'Listas',
                    icone: Icons.list_alt_outlined,
                    iconeSelecionado: Icons.list_alt,
                    selecionado: _rotaListasAtiva(rotaAtual),
                    onTap: () => _navegar(context, '/listas'),
                  ),
                  if (compraSessao != null)
                    _ItemNav(
                      rotulo: 'Compra em andamento',
                      icone: Icons.shopping_cart_outlined,
                      iconeSelecionado: Icons.shopping_cart,
                      selecionado: rotaAtual == '/compra',
                      subtitulo: _subtituloCompra(compraSessao),
                      onTap: () => _navegar(context, '/compra'),
                    ),
                  _ItemNav(
                    rotulo: 'Histórico',
                    icone: Icons.history_outlined,
                    iconeSelecionado: Icons.history,
                    selecionado: rotaAtual.startsWith('/historico'),
                    onTap: () => _navegar(context, '/historico'),
                  ),
                  _ItemNav(
                    rotulo: 'Configurações',
                    icone: Icons.settings_outlined,
                    iconeSelecionado: Icons.settings,
                    selecionado: rotaAtual == '/configuracoes',
                    onTap: () => _navegar(context, '/configuracoes'),
                  ),
                  _ItemNav(
                    rotulo: 'Sobre',
                    icone: Icons.info_outline,
                    iconeSelecionado: Icons.info,
                    selecionado: rotaAtual == '/sobre',
                    onTap: () => _navegar(context, '/sobre'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Sair'),
              onTap: () => SystemNavigator.pop(),
            ),
          ],
        ),
      ),
    );
  }

  bool _rotaListasAtiva(String rota) {
    return rota == '/listas' || rota.startsWith('/listas/');
  }

  String _subtituloCompra(CompraSessao sessao) {
    final total = sessao.itens.length;
    final comprados = sessao.itens.where((i) => i.comprado).length;
    if (total == 0) {
      return sessao.modeloNome;
    }
    return '${sessao.modeloNome} · $comprados/$total';
  }

  void _navegar(BuildContext context, String destino) {
    fechaDrawer?.call();
    final atual = GoRouterState.of(context).matchedLocation;
    if (atual == destino) return;
    if (destino == '/compra') {
      context.push(destino);
    } else {
      context.go(destino);
    }
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: AppNavigationPanel(
        fechaDrawer: () => Navigator.pop(context),
      ),
    );
  }
}

class _CabecalhoDrawer extends StatelessWidget {
  const _CabecalhoDrawer({this.apelido});

  final String? apelido;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppTheme.containerPrimario,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              color: AppTheme.primario,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Lista Mercado',
            style: textTheme.titleMedium?.copyWith(
              color: AppTheme.primarioEscuro,
            ),
          ),
          if (apelido != null && apelido!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Olá, $apelido',
              style: textTheme.bodyMedium?.copyWith(color: AppTheme.neutro),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemNav extends StatelessWidget {
  const _ItemNav({
    required this.rotulo,
    required this.icone,
    required this.iconeSelecionado,
    required this.selecionado,
    required this.onTap,
    this.subtitulo,
  });

  final String rotulo;
  final IconData icone;
  final IconData iconeSelecionado;
  final bool selecionado;
  final VoidCallback onTap;
  final String? subtitulo;

  @override
  Widget build(BuildContext context) {
    final fundo = selecionado ? AppTheme.containerPrimario : Colors.transparent;
    final corIcone =
        selecionado ? AppTheme.primario : AppTheme.neutro;
    return Material(
      color: fundo,
      child: ListTile(
        leading: Icon(
          selecionado ? iconeSelecionado : icone,
          color: corIcone,
        ),
        title: Text(
          rotulo,
          style: TextStyle(
            fontWeight: selecionado ? FontWeight.w600 : FontWeight.w400,
            color: AppTheme.primarioEscuro,
          ),
        ),
        subtitle: subtitulo != null
            ? Text(
                subtitulo!,
                style: Theme.of(context).textTheme.bodySmall,
              )
            : null,
        onTap: onTap,
        minVerticalPadding: 12,
      ),
    );
  }
}
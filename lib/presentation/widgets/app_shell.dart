import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import 'app_drawer.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.title,
    required this.body,
    this.floatingActionButton,
    this.actions,
    this.bottomNavigationBar,
    this.telaPrincipal = false,
  });

  final String title;
  final Widget body;
  final Widget? floatingActionButton;
  final List<Widget>? actions;
  final Widget? bottomNavigationBar;

  /// Telas de primeiro nível (drawer): Listas, Histórico, etc.
  final bool telaPrincipal;

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;
    final layoutLargo = largura >= AppTheme.breakpointLargo;
    final mostrarVoltar = !telaPrincipal;

    final corpo = layoutLargo
        ? Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppTheme.larguraConteudoMax),
              child: body,
            ),
          )
        : body;

    final appBar = AppBar(
      title: Text(title),
      actions: actions,
      leading: mostrarVoltar
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Voltar',
              onPressed: () => context.pop(),
            )
          : null,
    );

    if (layoutLargo && telaPrincipal) {
      return Scaffold(
        body: Row(
          children: [
            const SizedBox(
              width: AppTheme.larguraNavPersistente,
              child: AppNavigationPanel(),
            ),
            Expanded(
              child: Scaffold(
                appBar: appBar,
                body: corpo,
                floatingActionButton: floatingActionButton,
                bottomNavigationBar: bottomNavigationBar,
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      drawer: telaPrincipal ? const AppDrawer() : null,
      body: corpo,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
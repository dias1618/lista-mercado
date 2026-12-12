import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
    final mostrarVoltar = !telaPrincipal;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actions,
        leading: mostrarVoltar
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                tooltip: 'Voltar',
                onPressed: () => context.pop(),
              )
            : null,
      ),
      drawer: telaPrincipal ? const AppDrawer() : null,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
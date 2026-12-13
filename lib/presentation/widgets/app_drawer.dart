import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/dependencias.dart';
import '../theme/app_theme.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferenciasLocal = ref.watch(preferenciasLocalProvider);
    return Drawer(
      child: SafeArea(
        child: FutureBuilder<String?>(
          future: preferenciasLocal.obterApelido(),
          builder: (context, snapshot) {
            final apelido = snapshot.data;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DrawerHeader(
                  decoration: const BoxDecoration(color: AppTheme.primario),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      apelido == null ? 'Lista Mercado' : 'Olá, $apelido',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.list_alt),
                  title: const Text('Listas'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/listas');
                  },
                ),
                Builder(
                  builder: (context) {
                    final compraSessao =
                        ref.watch(compraSessaoAtivaProvider).value;
                    if (compraSessao == null) {
                      return const SizedBox.shrink();
                    }
                    return ListTile(
                      leading: const Icon(Icons.shopping_cart_outlined),
                      title: const Text('Compra em andamento'),
                      subtitle: Text(compraSessao.modeloNome),
                      onTap: () {
                        Navigator.pop(context);
                        context.push('/compra');
                      },
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Histórico de compras'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/historico');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('Sobre'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/sobre');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Configurações'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/configuracoes');
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.exit_to_app),
                  title: const Text('Sair'),
                  onTap: () => SystemNavigator.pop(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
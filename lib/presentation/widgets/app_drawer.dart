import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferenciasLocal = ref.watch(preferenciasLocalProvider);
    final preferenciasApp = ref.watch(preferenciasAppProvider);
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
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Histórico de compras'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/historico');
                  },
                ),
                if (preferenciasApp.agendamentoHabilitado)
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text('Agendamentos'),
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/agendamentos');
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
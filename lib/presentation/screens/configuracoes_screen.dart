import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/preferencias_app_notifier.dart';
import '../widgets/app_shell.dart';

class ConfiguracoesScreen extends ConsumerWidget {
  const ConfiguracoesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final preferenciasAppNotifier = ref.read(preferenciasAppProvider.notifier);

    return AppShell(
      telaPrincipal: true,
      title: 'Configurações',
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Comportamento das listas e compras',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          SwitchListTile(
            title: const Text('Controle por categoria'),
            subtitle: const Text(
              'Categoria nos itens, ordenação e formulários',
            ),
            value: preferenciasApp.controlePorCategoria,
            onChanged: (valor) => preferenciasAppNotifier.atualizar(
              preferenciasApp.copyWith(controlePorCategoria: valor),
            ),
          ),
          SwitchListTile(
            title: const Text('Preço na hora da compra'),
            subtitle: const Text('Lançar e ver valores durante a compra'),
            value: preferenciasApp.precoNaCompra,
            onChanged: (valor) => preferenciasAppNotifier.atualizar(
              preferenciasApp.copyWith(precoNaCompra: valor),
            ),
          ),
          SwitchListTile(
            title: const Text('Controle por unidades'),
            subtitle: const Text('Unidade (kg, L, un…) nos itens'),
            value: preferenciasApp.controlePorUnidades,
            onChanged: (valor) => preferenciasAppNotifier.atualizar(
              preferenciasApp.copyWith(controlePorUnidades: valor),
            ),
          ),
          const Divider(height: 16),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Recursos do app',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          SwitchListTile(
            title: const Text('Agendamento de idas ao mercado'),
            subtitle: const Text(
              'Menu Agendamentos e criação de compromissos',
            ),
            value: preferenciasApp.agendamentoHabilitado,
            onChanged: (valor) => preferenciasAppNotifier.atualizar(
              preferenciasApp.copyWith(agendamentoHabilitado: valor),
            ),
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.store_outlined),
            title: const Text('Mercados'),
            subtitle: const Text('Cadastre mercados para usar nas compras'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/mercados'),
          ),
        ],
      ),
    );
  }
}
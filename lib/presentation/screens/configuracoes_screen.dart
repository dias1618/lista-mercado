import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/preferencias_app_notifier.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';
import '../widgets/page_section_header.dart';

class ConfiguracoesScreen extends ConsumerWidget {
  const ConfiguracoesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final preferenciasAppNotifier = ref.read(preferenciasAppProvider.notifier);
    final divider = Divider(
      height: 1,
      color: Theme.of(context).colorScheme.outlineVariant,
    );

    return AppShell(
      telaPrincipal: true,
      title: 'Configurações',
      body: ListView(
        children: [
          const PageSectionHeader(rotulo: 'Preferências'),
          AppSurfaceCard(
            padding: EdgeInsets.zero,
            margin: const EdgeInsets.only(
              left: AppTheme.paddingPagina,
              right: AppTheme.paddingPagina,
              bottom: AppTheme.espacoEntreCampos,
            ),
            child: Column(
              children: [
                _PreferenciaSwitch(
                  titulo: 'Controle por categoria',
                  subtitulo: 'Categoria nos itens, ordenação e formulários',
                  valor: preferenciasApp.controlePorCategoria,
                  onChanged: (valor) => preferenciasAppNotifier.atualizar(
                    preferenciasApp.copyWith(controlePorCategoria: valor),
                  ),
                ),
                divider,
                _PreferenciaSwitch(
                  titulo: 'Preço na hora da compra',
                  subtitulo: 'Lançar e ver valores durante a compra',
                  valor: preferenciasApp.precoNaCompra,
                  onChanged: (valor) => preferenciasAppNotifier.atualizar(
                    preferenciasApp.copyWith(precoNaCompra: valor),
                  ),
                ),
                divider,
                _PreferenciaSwitch(
                  titulo: 'Valor total ao concluir',
                  subtitulo: 'Perguntar o total pago ao finalizar a compra',
                  valor: preferenciasApp.valorTotalAoConcluir,
                  onChanged: (valor) => preferenciasAppNotifier.atualizar(
                    preferenciasApp.copyWith(valorTotalAoConcluir: valor),
                  ),
                ),
                divider,
                _PreferenciaSwitch(
                  titulo: 'Controle por unidades',
                  subtitulo: 'Unidade (kg, L, un…) nos itens',
                  valor: preferenciasApp.controlePorUnidades,
                  onChanged: (valor) => preferenciasAppNotifier.atualizar(
                    preferenciasApp.copyWith(controlePorUnidades: valor),
                  ),
                ),
              ],
            ),
          ),
          const PageSectionHeader(
            rotulo: 'Cadastros',
            padding: EdgeInsets.fromLTRB(
              AppTheme.paddingPagina,
              0,
              AppTheme.paddingPagina,
              AppTheme.espacoSecao,
            ),
          ),
          AppSurfaceCard(
            onTap: () => context.push('/mercados'),
            child: Row(
              children: [
                const Icon(Icons.store_outlined, color: AppTheme.primario),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mercados',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Cadastre mercados para usar nas compras',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.neutro,
                            ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppTheme.neutroClaro),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _PreferenciaSwitch extends StatelessWidget {
  const _PreferenciaSwitch({
    required this.titulo,
    required this.subtitulo,
    required this.valor,
    required this.onChanged,
  });

  final String titulo;
  final String subtitulo;
  final bool valor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.paddingPagina,
        vertical: 12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  subtitulo,
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(
            value: valor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
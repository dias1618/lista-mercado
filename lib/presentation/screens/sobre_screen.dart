import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppShell(
      telaPrincipal: true,
      title: 'Sobre',
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.paddingPagina),
        children: [
          const SizedBox(height: 8),
          Center(
            child: Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppTheme.containerPrimario,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                size: 48,
                color: AppTheme.primario,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Lista Mercado',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.primarioEscuro,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Versão 0.1.0',
            style: textTheme.bodyMedium?.copyWith(color: AppTheme.neutro),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            'Monte modelos de compras, reutilize nas idas ao mercado e '
            'acompanhe seu histórico — tudo no seu aparelho, sem login.',
            style: textTheme.bodyLarge?.copyWith(color: AppTheme.neutro),
          ),
          const SizedBox(height: AppTheme.espacoEntreCampos),
          AppSurfaceCard(
            margin: EdgeInsets.zero,
            child: Text(
              'Lembretes e agendamentos de compra não fazem parte desta '
              'versão do app; o foco é listas, compras e histórico no '
              'aparelho.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppTheme.neutro,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
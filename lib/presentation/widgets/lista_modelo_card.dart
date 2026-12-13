import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_surface_card.dart';

class ListaModeloCard extends StatelessWidget {
  const ListaModeloCard({
    super.key,
    required this.nome,
    required this.quantidadeItens,
    required this.onTap,
  });

  final String nome;
  final int quantidadeItens;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final meta = quantidadeItens == 1 ? '1 item' : '$quantidadeItens itens';
    return AppSurfaceCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nome, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  meta,
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppTheme.neutroClaro),
        ],
      ),
    );
  }
}
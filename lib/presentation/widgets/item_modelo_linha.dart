import 'package:flutter/material.dart';

import '../../domain/entity/item_modelo.dart';
import '../../domain/entity/preferencias_app.dart';
import '../theme/app_theme.dart';
import '../util/exibicao_item.dart';
import 'app_surface_card.dart';

class ItemModeloLinha extends StatelessWidget {
  const ItemModeloLinha({
    super.key,
    required this.itemModelo,
    required this.preferenciasApp,
    required this.onEditar,
    required this.onRemover,
  });

  final ItemModelo itemModelo;
  final PreferenciasApp preferenciasApp;
  final VoidCallback onEditar;
  final VoidCallback onRemover;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppSurfaceCard(
      margin: const EdgeInsets.only(
        left: AppTheme.paddingPagina,
        right: AppTheme.paddingPagina,
        bottom: AppTheme.espacoSecao,
      ),
      onTap: onEditar,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(itemModelo.produto, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  rotuloDetalheItem(
                    quantidade: itemModelo.quantidade,
                    unidade: itemModelo.unidade,
                    categoria: itemModelo.categoria,
                    preferenciasApp: preferenciasApp,
                  ),
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.neutro),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Ações',
            onSelected: (acao) {
              switch (acao) {
                case 'editar':
                  onEditar();
                case 'remover':
                  onRemover();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'editar',
                child: Text('Editar'),
              ),
              PopupMenuItem(
                value: 'remover',
                child: Text(
                  'Remover',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
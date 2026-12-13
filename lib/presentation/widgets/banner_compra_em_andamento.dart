import 'package:flutter/material.dart';

import '../../domain/entity/compra_sessao.dart';
import '../theme/app_theme.dart';

class BannerCompraEmAndamento extends StatelessWidget {
  const BannerCompraEmAndamento({
    super.key,
    required this.compraSessao,
    required this.onContinuar,
  });

  final CompraSessao compraSessao;
  final VoidCallback onContinuar;

  @override
  Widget build(BuildContext context) {
    final comprados =
        compraSessao.itens.where((itemCompra) => itemCompra.comprado).length;
    final total = compraSessao.itens.length;
    final progresso = total == 0 ? 0.0 : comprados / total;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppTheme.containerPrimario,
      elevation: 0,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppTheme.containerPrimario,
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Compra em andamento',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primarioEscuro,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${compraSessao.modeloNome} · $comprados/$total itens',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onContinuar,
                  child: const Text('Continuar'),
                ),
              ],
            ),
          ),
          LinearProgressIndicator(
            value: progresso,
            minHeight: 3,
            backgroundColor: AppTheme.superficieElevada,
            color: AppTheme.primario,
          ),
        ],
        ),
      ),
    );
  }
}
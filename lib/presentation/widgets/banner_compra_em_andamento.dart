import 'package:flutter/material.dart';

import '../../domain/entity/compra_sessao.dart';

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
    return Material(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Compra em andamento',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${compraSessao.modeloNome} · $comprados/$total itens',
                  ),
                  Text(
                    'Salva neste aparelho — pode retomar quando quiser',
                    style: Theme.of(context).textTheme.bodySmall,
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
    );
  }
}
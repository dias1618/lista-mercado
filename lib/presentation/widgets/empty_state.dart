import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.titulo,
    required this.mensagem,
    this.acaoRotulo,
    this.onAcao,
  });

  final IconData icon;
  final String titulo;
  final String mensagem;
  final String? acaoRotulo;
  final VoidCallback? onAcao;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(AppTheme.paddingPagina * 2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(
              color: AppTheme.containerPrimario,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 48, color: AppTheme.primario),
          ),
          const SizedBox(height: 24),
          Text(
            titulo,
            style: textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            mensagem,
            style: textTheme.bodyMedium?.copyWith(color: AppTheme.neutro),
            textAlign: TextAlign.center,
          ),
          if (acaoRotulo != null && onAcao != null) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onAcao,
                child: Text(acaoRotulo!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
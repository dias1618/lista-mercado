import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Barra de ação fixa na base (compra, modelo).
class StickyActionBar extends StatelessWidget {
  const StickyActionBar({
    super.key,
    this.textoAuxiliar,
    required this.child,
  });

  final String? textoAuxiliar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final divisor = Theme.of(context).colorScheme.outlineVariant;
    return Material(
      color: AppTheme.superficieElevada,
      elevation: 0,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: divisor)),
        ),
        child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTheme.paddingPagina,
            12,
            AppTheme.paddingPagina,
            12,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (textoAuxiliar != null) ...[
                Text(
                  textoAuxiliar!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.neutro,
                      ),
                ),
                const SizedBox(height: 8),
              ],
              child,
            ],
          ),
        ),
      ),
      ),
    );
  }
}

/// Progresso + ação principal em largura total e secundária discreta (lista com compra salva).
class BarraCompraSalvaNoModelo extends StatelessWidget {
  const BarraCompraSalvaNoModelo({
    super.key,
    required this.itensMarcados,
    required this.totalItens,
    required this.onContinuar,
    required this.onRecomecar,
  });

  final int itensMarcados;
  final int totalItens;
  final VoidCallback onContinuar;
  final VoidCallback onRecomecar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final fracao = totalItens == 0 ? 0.0 : itensMarcados / totalItens;

    return StickyActionBar(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Compra salva',
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: AppTheme.neutro,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '$itensMarcados/$totalItens',
                style: tema.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primarioEscuro,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: fracao,
              minHeight: 4,
              backgroundColor: AppTheme.containerPrimario,
              color: AppTheme.primario,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onContinuar,
              child: const Text('Continuar compra'),
            ),
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: onRecomecar,
            child: const Text('Recomeçar do zero'),
          ),
        ],
      ),
    );
  }
}
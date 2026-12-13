import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../util/exibicao_item.dart';

/// Quantidade com − / + e edição direta no meio.
class CampoQuantidade extends StatelessWidget {
  const CampoQuantidade({
    super.key,
    required this.controller,
    this.passo = 1,
    this.minimoAoAjustar = 1,
  });

  final TextEditingController controller;
  final double passo;
  final double minimoAoAjustar;

  double _lerValor() {
    return double.tryParse(controller.text.replaceAll(',', '.')) ??
        minimoAoAjustar;
  }

  void _gravarValor(double valor) {
    final limitado = valor < minimoAoAjustar ? minimoAoAjustar : valor;
    controller.text = formatarQuantidadeNumero(limitado);
  }

  void _ajustar(double delta) {
    _gravarValor(_lerValor() + delta);
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final corIcone = tema.colorScheme.primary;

    return InputDecorator(
      decoration: const InputDecoration(labelText: 'Quantidade'),
      child: Row(
        children: [
          IconButton.filledTonal(
            tooltip: 'Diminuir',
            onPressed: () => _ajustar(-passo),
            icon: const Icon(Icons.remove),
            style: IconButton.styleFrom(
              foregroundColor: corIcone,
              minimumSize: const Size(48, 48),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.center,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ),
          IconButton.filledTonal(
            tooltip: 'Aumentar',
            onPressed: () => _ajustar(passo),
            icon: const Icon(Icons.add),
            style: IconButton.styleFrom(
              foregroundColor: corIcone,
              minimumSize: const Size(48, 48),
            ),
          ),
        ],
      ),
    );
  }
}
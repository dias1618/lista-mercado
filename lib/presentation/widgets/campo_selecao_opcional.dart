import 'package:flutter/material.dart';

/// Combo somente seleção (sem digitação).
class CampoSelecaoOpcional extends StatelessWidget {
  const CampoSelecaoOpcional({
    super.key,
    required this.label,
    required this.valor,
    required this.opcoes,
    required this.onAlterado,
    this.incluirOpcaoNenhum = true,
    this.rotuloNenhum = 'Nenhum',
    this.exibirRotuloNoCampo = true,
  });

  final String label;
  final String? valor;
  final List<String> opcoes;
  final ValueChanged<String?> onAlterado;
  final bool incluirOpcaoNenhum;
  final String rotuloNenhum;
  final bool exibirRotuloNoCampo;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String?>(
      key: ValueKey('$label-$valor-$incluirOpcaoNenhum'),
      initialValue: valor,
      decoration: InputDecoration(
        labelText: exibirRotuloNoCampo ? label : null,
      ),
      items: [
        if (incluirOpcaoNenhum)
          DropdownMenuItem<String?>(
            value: null,
            child: Text(rotuloNenhum),
          ),
        ...opcoes.map(
          (opcao) => DropdownMenuItem<String?>(
            value: opcao,
            child: Text(opcao),
          ),
        ),
      ],
      onChanged: onAlterado,
    );
  }
}
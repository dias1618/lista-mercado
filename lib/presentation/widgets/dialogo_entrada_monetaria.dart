import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../util/entrada_monetaria.dart';
import 'dialogo_adicionar_item.dart';

/// Resultado ao fechar [DialogoEntradaMonetaria] com confirmar.
typedef ResultadoDialogoMonetario = ({bool confirmado, double? valor});

/// Diálogo compacto com campo somente monetário (reais).
class DialogoEntradaMonetaria extends StatefulWidget {
  const DialogoEntradaMonetaria({
    super.key,
    required this.titulo,
    required this.rotulo,
    this.valorInicial,
    this.textoHelper,
    this.textoConfirmar = 'Salvar',
    this.permitirVazio = true,
  });

  final String titulo;
  final String rotulo;
  final double? valorInicial;
  final String? textoHelper;
  final String textoConfirmar;
  final bool permitirVazio;

  @override
  State<DialogoEntradaMonetaria> createState() =>
      _DialogoEntradaMonetariaState();
}

class _DialogoEntradaMonetariaState extends State<DialogoEntradaMonetaria> {
  late final TextEditingController _controller;
  String? _erroCampo;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.valorInicial != null
          ? EntradaMonetaria.formatarDeReais(widget.valorInicial!)
          : '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _confirmar() {
    final resultado = EntradaMonetaria.interpretar(_controller.text);
    if (resultado.erro != null) {
      setState(() => _erroCampo = resultado.erro);
      return;
    }
    if (!widget.permitirVazio && resultado.valor == null) {
      setState(() => _erroCampo = 'Informe o valor total.');
      return;
    }
    Navigator.pop(
      context,
      (confirmado: true, valor: resultado.valor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.raioSheet),
      ),
      title: Text(widget.titulo),
      contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CampoFormularioComRotulo(
              rotulo: widget.rotulo,
              child: TextField(
                controller: _controller,
                autofocus: true,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: EntradaMonetaria.formatadores,
                decoration: InputDecoration(
                  hintText: '0,00',
                  helperText: widget.textoHelper,
                  errorText: _erroCampo,
                ),
                onChanged: (_) {
                  if (_erroCampo != null) {
                    setState(() => _erroCampo = null);
                  }
                },
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _confirmar,
                    child: Text(widget.textoConfirmar),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
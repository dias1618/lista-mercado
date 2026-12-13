import 'package:flutter/material.dart';

import '../../domain/entity/preferencias_app.dart';
import '../theme/app_theme.dart';
import '../util/exibicao_item.dart';
import 'campo_quantidade.dart';
import 'campo_selecao_opcional.dart';

class DadosIniciaisDialogoItem {
  const DadosIniciaisDialogoItem({
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
  });

  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
}

class ResultadoDialogoItem {
  const ResultadoDialogoItem({
    required this.produto,
    required this.quantidade,
    required this.unidade,
    required this.categoria,
  });

  final String produto;
  final double quantidade;
  final String unidade;
  final String categoria;
}

/// Rótulo legível acima do campo (evita label flutuante no contorno).
class CampoFormularioComRotulo extends StatelessWidget {
  const CampoFormularioComRotulo({
    super.key,
    required this.rotulo,
    required this.child,
  });

  final String rotulo;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final rotuloEstilo = Theme.of(context).textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 13,
          color: AppTheme.primarioEscuro,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(rotulo, style: rotuloEstilo),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class DialogoAdicionarItem extends StatefulWidget {
  const DialogoAdicionarItem({
    super.key,
    required this.titulo,
    required this.textoConfirmar,
    required this.preferenciasApp,
    required this.unidadesSugestao,
    required this.categoriasSugestao,
    this.autofocusProduto = false,
    this.dadosIniciais,
  });

  final String titulo;
  final String textoConfirmar;
  final PreferenciasApp preferenciasApp;
  final List<String> unidadesSugestao;
  final List<String> categoriasSugestao;
  final bool autofocusProduto;
  final DadosIniciaisDialogoItem? dadosIniciais;

  @override
  State<DialogoAdicionarItem> createState() => _DialogoAdicionarItemState();
}

class _DialogoAdicionarItemState extends State<DialogoAdicionarItem> {
  late final TextEditingController _produtoController;
  late final TextEditingController _quantidadeController;
  late String? _unidadeSelecionada;
  String? _categoriaSelecionada;

  @override
  void initState() {
    super.initState();
    final iniciais = widget.dadosIniciais;
    _produtoController = TextEditingController(text: iniciais?.produto ?? '');
    _quantidadeController = TextEditingController(
      text: iniciais != null
          ? formatarQuantidadeNumero(iniciais.quantidade)
          : '1',
    );
    if (iniciais != null &&
        iniciais.unidade.isNotEmpty &&
        widget.unidadesSugestao.contains(iniciais.unidade)) {
      _unidadeSelecionada = iniciais.unidade;
    } else if (widget.unidadesSugestao.contains('UN')) {
      _unidadeSelecionada = 'UN';
    } else if (widget.unidadesSugestao.isNotEmpty) {
      _unidadeSelecionada = widget.unidadesSugestao.first;
    } else {
      _unidadeSelecionada = null;
    }
    _categoriaSelecionada = iniciais != null &&
            iniciais.categoria.isNotEmpty &&
            widget.categoriasSugestao.contains(iniciais.categoria)
        ? iniciais.categoria
        : null;
  }

  @override
  void dispose() {
    _produtoController.dispose();
    _quantidadeController.dispose();
    super.dispose();
  }

  void _confirmar() {
    final quantidade = double.tryParse(
          _quantidadeController.text.replaceAll(',', '.'),
        ) ??
        0;
    Navigator.pop(
      context,
      ResultadoDialogoItem(
        produto: _produtoController.text,
        quantidade: quantidade,
        unidade: _unidadeSelecionada ?? '',
        categoria: _categoriaSelecionada ?? '',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final preferenciasApp = widget.preferenciasApp;
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.raioSheet),
      ),
      title: Text(widget.titulo),
      contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      actionsPadding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CampoFormularioComRotulo(
              rotulo: 'Produto',
              child: TextField(
                controller: _produtoController,
                decoration: const InputDecoration(
                  hintText: 'Nome do produto',
                ),
                autofocus: widget.autofocusProduto,
                textCapitalization: TextCapitalization.sentences,
              ),
            ),
            const SizedBox(height: AppTheme.espacoEntreCampos),
            CampoFormularioComRotulo(
              rotulo: 'Quantidade',
              child: CampoQuantidade(
                controller: _quantidadeController,
                exibirRotuloNoCampo: false,
              ),
            ),
            if (preferenciasApp.controlePorUnidades) ...[
              const SizedBox(height: AppTheme.espacoEntreCampos),
              CampoFormularioComRotulo(
                rotulo: 'Unidade',
                child: CampoSelecaoOpcional(
                  label: 'Unidade',
                  valor: _unidadeSelecionada,
                  opcoes: widget.unidadesSugestao,
                  incluirOpcaoNenhum: false,
                  exibirRotuloNoCampo: false,
                  onAlterado: (v) => setState(() => _unidadeSelecionada = v),
                ),
              ),
            ],
            if (preferenciasApp.controlePorCategoria) ...[
              const SizedBox(height: AppTheme.espacoEntreCampos),
              CampoFormularioComRotulo(
                rotulo: 'Categoria',
                child: CampoSelecaoOpcional(
                  label: 'Categoria',
                  valor: _categoriaSelecionada,
                  opcoes: widget.categoriasSugestao,
                  exibirRotuloNoCampo: false,
                  onAlterado: (v) => setState(() => _categoriaSelecionada = v),
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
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
    );
  }
}
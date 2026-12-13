import 'package:flutter/material.dart';

import '../../domain/entity/preferencias_app.dart';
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
      title: Text(widget.titulo),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _produtoController,
              decoration: const InputDecoration(labelText: 'Produto'),
              autofocus: widget.autofocusProduto,
            ),
            CampoQuantidade(controller: _quantidadeController),
            if (preferenciasApp.controlePorUnidades)
              CampoSelecaoOpcional(
                label: 'Unidade',
                valor: _unidadeSelecionada,
                opcoes: widget.unidadesSugestao,
                incluirOpcaoNenhum: false,
                onAlterado: (v) => setState(() => _unidadeSelecionada = v),
              ),
            if (preferenciasApp.controlePorCategoria)
              CampoSelecaoOpcional(
                label: 'Categoria',
                valor: _categoriaSelecionada,
                opcoes: widget.categoriasSugestao,
                onAlterado: (v) => setState(() => _categoriaSelecionada = v),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _confirmar,
          child: Text(widget.textoConfirmar),
        ),
      ],
    );
  }
}
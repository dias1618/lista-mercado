import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/value/ordenacao_itens_modo.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';
import 'page_section_header.dart';

/// Chips de ordenação compartilhados (modelo e compra).
class OrdenacaoChipsBar extends ConsumerWidget {
  const OrdenacaoChipsBar({
    super.key,
    required this.controlePorCategoria,
  });

  final bool controlePorCategoria;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modo = ref.watch(ordenacaoModoProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.paddingPagina,
        AppTheme.espacoSecao,
        AppTheme.paddingPagina,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageSectionHeader(rotulo: 'Ordenar'),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _chip(ref, modo, OrdenacaoItensModo.nome, 'Nome'),
                if (controlePorCategoria)
                  _chip(ref, modo, OrdenacaoItensModo.categoria, 'Categoria'),
                _chip(ref, modo, OrdenacaoItensModo.ordemCadastro, 'Ordem'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(
    WidgetRef ref,
    OrdenacaoItensModo modoAtual,
    OrdenacaoItensModo modo,
    String rotulo,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(rotulo),
        selected: modoAtual == modo,
        onSelected: (_) =>
            ref.read(ordenacaoModoProvider.notifier).state = modo,
      ),
    );
  }
}
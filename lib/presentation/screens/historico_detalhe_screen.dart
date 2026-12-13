import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entity/compra_sessao.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';

String _formatarData(DateTime data) {
  final d = data.day.toString().padLeft(2, '0');
  final m = data.month.toString().padLeft(2, '0');
  return '$d/$m/${data.year}';
}

class HistoricoDetalheScreen extends ConsumerStatefulWidget {
  const HistoricoDetalheScreen({super.key, required this.historicoId});

  final String historicoId;

  @override
  ConsumerState<HistoricoDetalheScreen> createState() =>
      _HistoricoDetalheScreenState();
}

class _HistoricoDetalheScreenState extends ConsumerState<HistoricoDetalheScreen> {
  CompraHistorico? _registro;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final registro = await ref
        .read(obterHistoricoCompraUseCaseProvider)
        .execute(widget.historicoId);
    if (mounted) {
      setState(() {
        _registro = registro;
        _carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const AppShell(
        title: 'Detalhe',
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    final registro = _registro;
    if (registro == null) {
      return const AppShell(
        title: 'Detalhe',
        body: Center(child: Text('Registro não encontrado')),
      );
    }
    return AppShell(
      title: registro.modeloNome,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Data: ${_formatarData(registro.dataCompra)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (registro.valorTotalCompra != null) ...[
            const SizedBox(height: 8),
            Text(
              'Total da compra: R\$ ${registro.valorTotalCompra!.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
          const SizedBox(height: 16),
          ...registro.itens.map(
            (item) => Card(
              child: ListTile(
                leading: Icon(
                  item.comprado ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: item.comprado ? Colors.green : Colors.grey,
                ),
                title: Text(item.produto),
                subtitle: Text(
                  [
                    rotuloDetalheItem(
                      quantidade: item.quantidade,
                      unidade: item.unidade,
                      categoria: item.categoria,
                      preferenciasApp: preferenciasApp,
                    ),
                    if (item.mercado != null) 'Mercado: ${item.mercado}',
                    if (registro.precoPorItemHabilitado && item.valor != null)
                      'Valor: R\$ ${item.valor!.toStringAsFixed(2)}',
                  ].join('\n'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
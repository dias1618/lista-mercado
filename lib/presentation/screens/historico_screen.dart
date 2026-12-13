import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../providers/dependencias.dart';
import '../widgets/app_shell.dart';

String _formatarData(DateTime data) {
  final d = data.day.toString().padLeft(2, '0');
  final m = data.month.toString().padLeft(2, '0');
  return '$d/$m/${data.year}';
}

class HistoricoScreen extends ConsumerStatefulWidget {
  const HistoricoScreen({super.key});

  @override
  ConsumerState<HistoricoScreen> createState() => _HistoricoScreenState();
}

class _HistoricoScreenState extends ConsumerState<HistoricoScreen> {
  List<CompraHistorico> _registros = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _recarregar();
  }

  Future<void> _recarregar() async {
    setState(() => _carregando = true);
    final lista =
        await ref.read(listarHistoricoCompraUseCaseProvider).execute();
    if (mounted) {
      setState(() {
        _registros = lista;
        _carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      telaPrincipal: true,
      title: 'Histórico de compras',
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _registros.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.history, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Nenhuma compra registrada',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _recarregar,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _registros.length,
                    itemBuilder: (context, index) {
                      final registro = _registros[index];
                      final comprados = registro.itens.where((i) => i.comprado).length;
                      final linhasSubtitulo = <String>[
                        '${_formatarData(registro.dataCompra)} · '
                        '$comprados/${registro.itens.length} itens comprados',
                      ];
                      if (registro.valorTotalCompra != null) {
                        linhasSubtitulo.add(
                          'Total: R\$ ${registro.valorTotalCompra!.toStringAsFixed(2)}',
                        );
                      }
                      return Card(
                        child: ListTile(
                          title: Text(registro.modeloNome),
                          subtitle: Text(linhasSubtitulo.join('\n')),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              context.push('/historico/${registro.id}'),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
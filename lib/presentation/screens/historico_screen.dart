import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/compra_sessao.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';
import '../util/entrada_monetaria.dart';
import '../util/exibicao_item.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';
import '../widgets/empty_state.dart';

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
              ? EmptyState(
                  icon: Icons.history_outlined,
                  titulo: 'Nenhuma compra registrada',
                  mensagem: 'Conclua uma compra para vê-la aqui',
                )
              : RefreshIndicator(
                  onRefresh: _recarregar,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    itemCount: _registros.length,
                    itemBuilder: (context, index) {
                      final registro = _registros[index];
                      final comprados =
                          registro.itens.where((i) => i.comprado).length;
                      final textTheme = Theme.of(context).textTheme;
                      final meta =
                          '${formatarDataHoraCompra(registro.dataCompra)} · '
                          '$comprados/${registro.itens.length} itens comprados';
                      return AppSurfaceCard(
                        margin: const EdgeInsets.fromLTRB(
                          AppTheme.paddingPagina,
                          AppTheme.espacoSecao / 2,
                          AppTheme.paddingPagina,
                          AppTheme.espacoEntreCampos,
                        ),
                        onTap: () =>
                            context.push('/historico/${registro.id}'),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    registro.modeloNome,
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    meta,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppTheme.neutro,
                                    ),
                                  ),
                                  if (registro.valorTotalCompra != null) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      'Total: ${EntradaMonetaria.exibirReais(registro.valorTotalCompra!)}',
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppTheme.primarioEscuro,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: AppTheme.neutroClaro,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
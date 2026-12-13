import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entity/mercado.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_surface_card.dart';
import '../widgets/empty_state.dart';

class MercadosScreen extends ConsumerStatefulWidget {
  const MercadosScreen({super.key});

  @override
  ConsumerState<MercadosScreen> createState() => _MercadosScreenState();
}

class _MercadosScreenState extends ConsumerState<MercadosScreen> {
  List<Mercado> _mercados = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _recarregar();
  }

  Future<void> _recarregar() async {
    setState(() => _carregando = true);
    final lista = await ref.read(listarMercadosUseCaseProvider).execute();
    if (!mounted) return;
    setState(() {
      _mercados = lista;
      _carregando = false;
    });
  }

  Future<void> _formulario({Mercado? mercado}) async {
    final nomeController = TextEditingController(text: mercado?.nome ?? '');
    final enderecoController =
        TextEditingController(text: mercado?.endereco ?? '');
    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: Text(mercado == null ? 'Novo mercado' : 'Editar mercado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome'),
              autofocus: true,
            ),
            const SizedBox(height: AppTheme.espacoEntreCampos),
            TextField(
              controller: enderecoController,
              decoration: const InputDecoration(labelText: 'Endereço (opcional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (salvar != true) return;
    try {
      if (mercado == null) {
        await ref.read(criarMercadoUseCaseProvider).execute(
              nome: nomeController.text,
              endereco: enderecoController.text,
            );
      } else {
        await ref.read(atualizarMercadoUseCaseProvider).execute(
              id: mercado.id,
              nome: nomeController.text,
              endereco: enderecoController.text,
            );
      }
      await _recarregar();
    } on AlertaException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.mensagem)),
      );
    }
  }

  Future<void> _excluir(Mercado mercado) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Excluir mercado'),
        content: Text('Remover "${mercado.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(excluirMercadoUseCaseProvider).execute(mercado.id);
    await _recarregar();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppShell(
      title: 'Mercados',
      floatingActionButton: _mercados.isEmpty
          ? null
          : FloatingActionButton(
              onPressed: () => _formulario(),
              child: const Icon(Icons.add),
            ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _mercados.isEmpty
              ? Center(
                  child: EmptyState(
                    icon: Icons.store_outlined,
                    titulo: 'Nenhum mercado',
                    mensagem: 'Cadastre onde você costuma comprar',
                    acaoRotulo: 'Novo mercado',
                    onAcao: () => _formulario(),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  itemCount: _mercados.length,
                  itemBuilder: (context, index) {
                    final mercado = _mercados[index];
                    return AppSurfaceCard(
                      onTap: () => _formulario(mercado: mercado),
                      margin: const EdgeInsets.fromLTRB(
                        AppTheme.paddingPagina,
                        AppTheme.espacoSecao / 2,
                        AppTheme.paddingPagina,
                        AppTheme.espacoEntreCampos,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mercado.nome,
                                  style: textTheme.titleMedium,
                                ),
                                if (mercado.endereco != null) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    mercado.endereco!,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppTheme.neutro,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Excluir mercado',
                            onPressed: () => _excluir(mercado),
                            icon: Icon(
                              Icons.delete_outline,
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
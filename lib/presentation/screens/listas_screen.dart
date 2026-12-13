import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';
import '../widgets/banner_compra_em_andamento.dart';
import '../widgets/empty_state.dart';
import '../widgets/lista_modelo_card.dart';
import '../widgets/page_section_header.dart';

class ListasScreen extends ConsumerStatefulWidget {
  const ListasScreen({super.key});

  @override
  ConsumerState<ListasScreen> createState() => _ListasScreenState();
}

class _ListasScreenState extends ConsumerState<ListasScreen> {
  List<ModeloLista> _modelos = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _recarregar();
  }

  Future<void> _recarregar() async {
    setState(() => _carregando = true);
    final modelos =
        await ref.read(listarModelosListaUseCaseProvider).execute();
    notificarCompraSessaoAlterada(ref);
    if (mounted) {
      setState(() {
        _modelos = modelos;
        _carregando = false;
      });
    }
  }

  Future<void> _novaLista() async {
    final nomeController = TextEditingController();
    final nome = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.raioSheet),
        ),
        title: const Text('Nova lista'),
        content: TextField(
          controller: nomeController,
          decoration: const InputDecoration(labelText: 'Nome da lista'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, nomeController.text),
            child: const Text('Criar'),
          ),
        ],
      ),
    );
    if (nome == null || nome.trim().isEmpty) return;
    try {
      await ref.read(criarModeloListaUseCaseProvider).execute(nome: nome);
      await _recarregar();
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Widget? _botaoFlutuanteOuNulo(bool layoutLargo) {
    if (layoutLargo) return null;
    return FloatingActionButton(
      onPressed: _novaLista,
      child: const Icon(Icons.add),
    );
  }

  @override
  Widget build(BuildContext context) {
    final compraSessaoAtiva = ref.watch(compraSessaoAtivaProvider).value;
    final layoutLargo =
        MediaQuery.sizeOf(context).width >= AppTheme.breakpointLargo;

    return AppShell(
      telaPrincipal: true,
      title: 'Listas',
      floatingActionButton: _botaoFlutuanteOuNulo(layoutLargo),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (compraSessaoAtiva != null)
                  BannerCompraEmAndamento(
                    compraSessao: compraSessaoAtiva,
                    onContinuar: () async {
                      await context.push('/compra');
                      notificarCompraSessaoAlterada(ref);
                    },
                  ),
                if (layoutLargo)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.paddingPagina,
                      AppTheme.paddingPagina,
                      AppTheme.paddingPagina,
                      0,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton.icon(
                        onPressed: _novaLista,
                        icon: const Icon(Icons.add),
                        label: const Text('Nova lista'),
                      ),
                    ),
                  ),
                Expanded(child: _corpoListas()),
              ],
            ),
    );
  }

  Widget _corpoListas() {
    if (_modelos.isEmpty) {
      return EmptyState(
        icon: Icons.list_alt_outlined,
        titulo: 'Nenhuma lista ainda',
        mensagem: 'Crie um modelo para usar no mercado',
        acaoRotulo: 'Nova lista',
        onAcao: _novaLista,
      );
    }
    return RefreshIndicator(
      onRefresh: _recarregar,
      child: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: [
          if (_modelos.isNotEmpty)
            const PageSectionHeader(rotulo: 'Suas listas'),
          ..._modelos.map(
            (modelo) => ListaModeloCard(
              nome: modelo.nome,
              quantidadeItens: modelo.itens.length,
              onTap: () async {
                await context.push('/listas/${modelo.id}');
                await _recarregar();
              },
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../widgets/app_shell.dart';
import '../widgets/banner_compra_em_andamento.dart';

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
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final compraSessaoAtiva = ref.watch(compraSessaoAtivaProvider).value;
    return AppShell(
      telaPrincipal: true,
      title: 'Listas',
      floatingActionButton: FloatingActionButton(
        onPressed: _novaLista,
        child: const Icon(Icons.add),
      ),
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
                Expanded(child: _corpoListas()),
              ],
            ),
    );
  }

  Widget _corpoListas() {
    if (_modelos.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.list_alt, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              const Text('Nenhuma lista ainda'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _novaLista,
                child: const Text('Nova lista'),
              ),
            ],
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _recarregar,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _modelos.length,
        itemBuilder: (context, index) {
          final modelo = _modelos[index];
          return Card(
            child: ListTile(
              title: Text(modelo.nome),
              subtitle: Text(
                '${modelo.itens.length} ${modelo.itens.length == 1 ? 'item' : 'itens'}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await context.push('/listas/${modelo.id}');
                await _recarregar();
              },
            ),
          );
        },
      ),
    );
  }
}
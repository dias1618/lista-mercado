import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entity/mercado.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../widgets/app_shell.dart';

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
    if (mounted) {
      setState(() {
        _mercados = lista;
        _carregando = false;
      });
    }
  }

  Future<void> _formulario({Mercado? mercado}) async {
    final nomeController = TextEditingController(text: mercado?.nome ?? '');
    final enderecoController =
        TextEditingController(text: mercado?.endereco ?? '');
    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(mercado == null ? 'Novo mercado' : 'Editar mercado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<void> _excluir(Mercado mercado) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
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
    return AppShell(
      title: 'Mercados',
      floatingActionButton: FloatingActionButton(
        onPressed: () => _formulario(),
        child: const Icon(Icons.add),
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _mercados.isEmpty
              ? const Center(child: Text('Cadastre seus mercados frequentes'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _mercados.length,
                  itemBuilder: (context, index) {
                    final mercado = _mercados[index];
                    return Card(
                      child: ListTile(
                        title: Text(mercado.nome),
                        subtitle: mercado.endereco != null
                            ? Text(mercado.endereco!)
                            : null,
                        onTap: () => _formulario(mercado: mercado),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _excluir(mercado),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
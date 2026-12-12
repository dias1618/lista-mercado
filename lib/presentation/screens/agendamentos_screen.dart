import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entity/agendamento_mercado.dart';
import '../../domain/entity/mercado.dart';
import '../../domain/entity/modelo_lista.dart';
import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../providers/preferencias_app_notifier.dart';
import '../widgets/app_shell.dart';

String _formatarDataHora(DateTime dataHora) {
  final d = dataHora.day.toString().padLeft(2, '0');
  final m = dataHora.month.toString().padLeft(2, '0');
  final h = dataHora.hour.toString().padLeft(2, '0');
  final min = dataHora.minute.toString().padLeft(2, '0');
  return '$d/$m/${dataHora.year} $h:$min';
}

class AgendamentosScreen extends ConsumerStatefulWidget {
  const AgendamentosScreen({super.key});

  @override
  ConsumerState<AgendamentosScreen> createState() => _AgendamentosScreenState();
}

class _AgendamentosScreenState extends ConsumerState<AgendamentosScreen> {
  List<AgendamentoMercado> _agendamentos = [];
  List<Mercado> _mercados = [];
  List<ModeloLista> _modelos = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _recarregar();
  }

  Future<void> _recarregar() async {
    setState(() => _carregando = true);
    final agendamentos =
        await ref.read(listarAgendamentosMercadoUseCaseProvider).execute();
    final mercados = await ref.read(listarMercadosUseCaseProvider).execute();
    final modelos = await ref.read(listarModelosListaUseCaseProvider).execute();
    if (mounted) {
      setState(() {
        _agendamentos = agendamentos;
        _mercados = mercados;
        _modelos = modelos;
        _carregando = false;
      });
    }
  }

  String _descricaoMercado(AgendamentoMercado agendamentoMercado) {
    if (agendamentoMercado.mercadoTexto != null) {
      return agendamentoMercado.mercadoTexto!;
    }
    if (agendamentoMercado.mercadoId != null) {
      for (final mercado in _mercados) {
        if (mercado.id == agendamentoMercado.mercadoId) {
          return mercado.nome;
        }
      }
    }
    return 'Mercado não informado';
  }

  Future<void> _novoAgendamento() async {
    DateTime dataHora = DateTime.now().add(const Duration(hours: 1));
    String? mercadoId;
    var mercadoOutro = '';
    var usarOutro = _mercados.isEmpty;
    String? modeloId;
    String? modeloNome;

    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setLocal) => AlertDialog(
          title: const Text('Novo agendamento'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: const Text('Data e hora'),
                  subtitle: Text(_formatarDataHora(dataHora)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final data = await showDatePicker(
                      context: context,
                      initialDate: dataHora,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (data == null) return;
                    if (!context.mounted) return;
                    final hora = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(dataHora),
                    );
                    if (hora == null) return;
                    setLocal(() {
                      dataHora = DateTime(
                        data.year,
                        data.month,
                        data.day,
                        hora.hour,
                        hora.minute,
                      );
                    });
                  },
                ),
                if (_mercados.isNotEmpty) ...[
                  DropdownButtonFormField<String?>(
                    initialValue: usarOutro ? '__outro__' : mercadoId,
                    decoration: const InputDecoration(labelText: 'Mercado'),
                    items: [
                      ..._mercados.map(
                        (m) => DropdownMenuItem(
                          value: m.id,
                          child: Text(m.nome),
                        ),
                      ),
                      const DropdownMenuItem(
                        value: '__outro__',
                        child: Text('Outro'),
                      ),
                    ],
                    onChanged: (v) => setLocal(() {
                      usarOutro = v == '__outro__';
                      mercadoId = usarOutro ? null : v;
                    }),
                  ),
                ],
                if (usarOutro || _mercados.isEmpty)
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Mercado (texto)',
                    ),
                    onChanged: (v) => mercadoOutro = v,
                  ),
                DropdownButtonFormField<String?>(
                  initialValue: modeloId,
                  decoration: const InputDecoration(
                    labelText: 'Lista-modelo (opcional)',
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text('Nenhuma'),
                    ),
                    ..._modelos.map(
                      (m) => DropdownMenuItem(
                        value: m.id,
                        child: Text(m.nome),
                      ),
                    ),
                  ],
                  onChanged: (v) => setLocal(() {
                    modeloId = v;
                    modeloNome = v == null
                        ? null
                        : _modelos.firstWhere((m) => m.id == v).nome;
                  }),
                ),
              ],
            ),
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
      ),
    );

    if (salvar != true) return;
    try {
      await ref.read(criarAgendamentoMercadoUseCaseProvider).execute(
            dataHora: dataHora,
            mercadoId: mercadoId,
            mercadoTexto: usarOutro || _mercados.isEmpty ? mercadoOutro : null,
            modeloId: modeloId,
            modeloNome: modeloNome,
          );
      await _recarregar();
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  Future<void> _excluir(AgendamentoMercado agendamentoMercado) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir agendamento'),
        content: const Text('Remover este compromisso?'),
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
    await ref
        .read(excluirAgendamentoMercadoUseCaseProvider)
        .execute(agendamentoMercado.id);
    await _recarregar();
  }

  @override
  Widget build(BuildContext context) {
    final preferenciasApp = ref.watch(preferenciasAppProvider);
    if (!preferenciasApp.agendamentoHabilitado) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/configuracoes');
      });
      return const AppShell(
        telaPrincipal: true,
        title: 'Agendamentos',
        body: SizedBox.shrink(),
      );
    }

    return AppShell(
      telaPrincipal: true,
      title: 'Agendamentos',
      floatingActionButton: FloatingActionButton(
        onPressed: _novoAgendamento,
        child: const Icon(Icons.add),
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _agendamentos.isEmpty
              ? const Center(
                  child: Text('Nenhuma ida ao mercado agendada'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _agendamentos.length,
                  itemBuilder: (context, index) {
                    final ag = _agendamentos[index];
                    return Card(
                      child: ListTile(
                        title: Text(_formatarDataHora(ag.dataHora)),
                        subtitle: Text(
                          [
                            _descricaoMercado(ag),
                            if (ag.modeloNome != null) 'Lista: ${ag.modeloNome}',
                          ].join('\n'),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _excluir(ag),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
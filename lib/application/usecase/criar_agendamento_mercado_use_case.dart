import 'package:uuid/uuid.dart';

import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/entity/agendamento_mercado.dart';
import '../../domain/port/agendamento_mercado_repository.dart';

class CriarAgendamentoMercadoUseCase {
  CriarAgendamentoMercadoUseCase({
    required CatalogoMensagens catalogoMensagens,
    required AgendamentoMercadoRepository agendamentoMercadoRepository,
    Uuid? uuid,
  })  : _catalogoMensagens = catalogoMensagens,
        _agendamentoMercadoRepository = agendamentoMercadoRepository,
        _uuid = uuid ?? const Uuid();

  final CatalogoMensagens _catalogoMensagens;
  final AgendamentoMercadoRepository _agendamentoMercadoRepository;
  final Uuid _uuid;

  Future<void> execute({
    required DateTime dataHora,
    String? mercadoId,
    String? mercadoTexto,
    String? modeloId,
    String? modeloNome,
  }) async {
    final agendamentoMercado = AgendamentoMercado(
      catalogoMensagens: _catalogoMensagens,
      id: _uuid.v4(),
      dataHora: dataHora,
      mercadoId: mercadoId,
      mercadoTexto: mercadoTexto,
      modeloId: modeloId,
      modeloNome: modeloNome,
    );
    await _agendamentoMercadoRepository.salvar(agendamentoMercado);
  }
}
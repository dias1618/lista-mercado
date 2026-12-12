import '../catalogo/catalogo_mensagens.dart';
import '../exception/alerta_exception.dart';

class AgendamentoMercado {
  AgendamentoMercado({
    required CatalogoMensagens catalogoMensagens,
    required this.id,
    required DateTime dataHora,
    this.mercadoId,
    String? mercadoTexto,
    this.modeloId,
    this.modeloNome,
  })  : dataHora = dataHora,
        mercadoTexto = mercadoTexto?.trim().isEmpty == true
            ? null
            : mercadoTexto?.trim() {
    if (mercadoId == null && this.mercadoTexto == null && modeloId == null) {
      throw AlertaException(
        'Informe mercado, texto de mercado ou lista-modelo.',
      );
    }
  }

  AgendamentoMercado.restaurar({
    required this.id,
    required DateTime dataHora,
    this.mercadoId,
    this.mercadoTexto,
    this.modeloId,
    this.modeloNome,
  }) : dataHora = dataHora;

  final String id;
  final DateTime dataHora;
  final String? mercadoId;
  final String? mercadoTexto;
  final String? modeloId;
  final String? modeloNome;

  String get rotuloMercado =>
      mercadoTexto ?? mercadoId ?? 'Mercado não informado';
}
import '../catalogo/catalogo_mensagens.dart';
import '../exception/alerta_exception.dart';

class Mercado {
  Mercado({
    required CatalogoMensagens catalogoMensagens,
    required this.id,
    required String nome,
    String? endereco,
  })  : nome = nome.trim(),
        endereco = endereco?.trim().isEmpty == true ? null : endereco?.trim() {
    if (this.nome.isEmpty) {
      throw AlertaException(catalogoMensagens.campoObrigatorio('Nome do mercado'));
    }
  }

  Mercado.restaurar({
    required this.id,
    required this.nome,
    this.endereco,
  });

  final String id;
  final String nome;
  final String? endereco;
}
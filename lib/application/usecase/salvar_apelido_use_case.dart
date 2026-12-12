import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/exception/alerta_exception.dart';
import '../../domain/port/preferencias_local.dart';

class SalvarApelidoUseCase {
  SalvarApelidoUseCase({
    required CatalogoMensagens catalogoMensagens,
    required PreferenciasLocal preferenciasLocal,
  })  : _catalogoMensagens = catalogoMensagens,
        _preferenciasLocal = preferenciasLocal;

  final CatalogoMensagens _catalogoMensagens;
  final PreferenciasLocal _preferenciasLocal;

  Future<void> execute(String apelidoBruto) async {
    final apelido = apelidoBruto.trim();
    if (apelido.isEmpty) {
      throw AlertaException(_catalogoMensagens.campoObrigatorio('Apelido'));
    }
    await _preferenciasLocal.salvarApelido(apelido);
  }
}
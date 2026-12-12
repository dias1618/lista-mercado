import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entity/preferencias_app.dart';
import '../../domain/port/preferencias_local.dart';
import '../../domain/value/ordenacao_itens_modo.dart';
import 'dependencias.dart';

class PreferenciasAppNotifier extends StateNotifier<PreferenciasApp> {
  PreferenciasAppNotifier(this._preferenciasLocal, this._ref)
      : super(PreferenciasApp.padrao) {
    carregar();
  }

  final PreferenciasLocal _preferenciasLocal;
  final Ref _ref;

  Future<void> carregar() async {
    state = await _preferenciasLocal.obterPreferenciasApp();
  }

  Future<void> atualizar(PreferenciasApp preferenciasApp) async {
    await _preferenciasLocal.salvarPreferenciasApp(preferenciasApp);
    state = preferenciasApp;
    if (!preferenciasApp.controlePorCategoria &&
        _ref.read(ordenacaoModoProvider) == OrdenacaoItensModo.categoria) {
      _ref.read(ordenacaoModoProvider.notifier).state =
          OrdenacaoItensModo.ordemCadastro;
    }
  }
}

final preferenciasAppProvider =
    StateNotifierProvider<PreferenciasAppNotifier, PreferenciasApp>((ref) {
  return PreferenciasAppNotifier(ref.watch(preferenciasLocalProvider), ref);
});
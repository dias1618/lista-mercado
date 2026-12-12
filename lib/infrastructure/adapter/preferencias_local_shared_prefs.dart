import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entity/preferencias_app.dart';
import '../../domain/port/preferencias_local.dart';

class PreferenciasLocalSharedPrefs implements PreferenciasLocal {
  PreferenciasLocalSharedPrefs(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  static const _chaveApelido = 'apelido';
  static const _chaveOnboarding = 'onboarding_concluido';
  static const _chaveControleCategoria = 'pref_controle_categoria';
  static const _chavePrecoNaCompra = 'pref_preco_compra';
  static const _chaveControleUnidades = 'pref_controle_unidades';
  static const _chaveAgendamentoHabilitado = 'pref_agendamento_habilitado';

  @override
  Future<bool> onboardingJaConcluido() async =>
      _sharedPreferences.getBool(_chaveOnboarding) ?? false;

  @override
  Future<String?> obterApelido() async =>
      _sharedPreferences.getString(_chaveApelido);

  @override
  Future<void> salvarApelido(String apelido) async {
    await _sharedPreferences.setString(_chaveApelido, apelido);
    await _sharedPreferences.setBool(_chaveOnboarding, true);
  }

  @override
  Future<PreferenciasApp> obterPreferenciasApp() async {
    return PreferenciasApp(
      controlePorCategoria:
          _sharedPreferences.getBool(_chaveControleCategoria) ?? true,
      precoNaCompra: _sharedPreferences.getBool(_chavePrecoNaCompra) ?? true,
      controlePorUnidades:
          _sharedPreferences.getBool(_chaveControleUnidades) ?? true,
      agendamentoHabilitado:
          _sharedPreferences.getBool(_chaveAgendamentoHabilitado) ?? true,
    );
  }

  @override
  Future<void> salvarPreferenciasApp(PreferenciasApp preferenciasApp) async {
    await _sharedPreferences.setBool(
      _chaveControleCategoria,
      preferenciasApp.controlePorCategoria,
    );
    await _sharedPreferences.setBool(
      _chavePrecoNaCompra,
      preferenciasApp.precoNaCompra,
    );
    await _sharedPreferences.setBool(
      _chaveControleUnidades,
      preferenciasApp.controlePorUnidades,
    );
    await _sharedPreferences.setBool(
      _chaveAgendamentoHabilitado,
      preferenciasApp.agendamentoHabilitado,
    );
  }
}
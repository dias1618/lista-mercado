import '../entity/preferencias_app.dart';

abstract class PreferenciasLocal {
  Future<bool> onboardingJaConcluido();

  Future<String?> obterApelido();

  Future<void> salvarApelido(String apelido);

  Future<PreferenciasApp> obterPreferenciasApp();

  Future<void> salvarPreferenciasApp(PreferenciasApp preferenciasApp);
}
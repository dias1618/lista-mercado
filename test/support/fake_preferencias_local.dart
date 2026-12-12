import 'package:lista_mercado/domain/entity/preferencias_app.dart';
import 'package:lista_mercado/domain/port/preferencias_local.dart';

class FakePreferenciasLocal implements PreferenciasLocal {
  String? apelido;
  bool onboardingConcluido = false;
  PreferenciasApp preferenciasApp = PreferenciasApp.padrao;

  @override
  Future<bool> onboardingJaConcluido() async => onboardingConcluido;

  @override
  Future<String?> obterApelido() async => apelido;

  @override
  Future<void> salvarApelido(String apelido) async {
    this.apelido = apelido;
    onboardingConcluido = true;
  }

  @override
  Future<PreferenciasApp> obterPreferenciasApp() async => preferenciasApp;

  @override
  Future<void> salvarPreferenciasApp(PreferenciasApp preferencias) async {
    preferenciasApp = preferencias;
  }
}
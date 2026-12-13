import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'infrastructure/adapter/preferencias_local_shared_prefs.dart';
import 'presentation/providers/dependencias.dart';
import 'presentation/router/app_router.dart';
import 'presentation/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  final preferenciasLocal =
      PreferenciasLocalSharedPrefs(sharedPreferences);
  final onboardingOk = await preferenciasLocal.onboardingJaConcluido();
  final apelido = await preferenciasLocal.obterApelido();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        onboardingConcluidoProvider.overrideWith((ref) => onboardingOk),
        apelidoProvider.overrideWith((ref) => apelido),
      ],
      child: const ListaMercadoApp(),
    ),
  );
}

class ListaMercadoApp extends ConsumerWidget {
  const ListaMercadoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'Lista Mercado',
      theme: AppTheme.material(),
      routerConfig: goRouter,
    );
  }
}
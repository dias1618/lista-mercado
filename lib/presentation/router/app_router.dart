import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/dependencias.dart';
import '../screens/agendamentos_screen.dart';
import '../screens/compra_sessao_screen.dart';
import '../screens/mercados_screen.dart';
import '../screens/configuracoes_screen.dart';
import '../screens/historico_detalhe_screen.dart';
import '../screens/historico_screen.dart';
import '../screens/listas_screen.dart';
import '../screens/modelo_detalhe_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/sobre_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboardingConcluidoListenable = ValueNotifier<bool>(
    ref.read(onboardingConcluidoProvider),
  );

  ref.listen<bool>(onboardingConcluidoProvider, (previous, next) {
    onboardingConcluidoListenable.value = next;
  });

  ref.onDispose(onboardingConcluidoListenable.dispose);

  final goRouter = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation:
        onboardingConcluidoListenable.value ? '/listas' : '/onboarding',
    refreshListenable: onboardingConcluidoListenable,
    redirect: (context, state) {
      final concluido = onboardingConcluidoListenable.value;
      final emOnboarding = state.matchedLocation == '/onboarding';
      if (!concluido && !emOnboarding) return '/onboarding';
      if (concluido && emOnboarding) return '/listas';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/listas',
        builder: (context, state) => const ListasScreen(),
        routes: [
          GoRoute(
            path: ':modeloId',
            builder: (context, state) => ModeloDetalheScreen(
              modeloId: state.pathParameters['modeloId']!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/compra',
        builder: (context, state) => const CompraSessaoScreen(),
      ),
      GoRoute(
        path: '/historico',
        builder: (context, state) => const HistoricoScreen(),
        routes: [
          GoRoute(
            path: ':historicoId',
            builder: (context, state) => HistoricoDetalheScreen(
              historicoId: state.pathParameters['historicoId']!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/sobre',
        builder: (context, state) => const SobreScreen(),
      ),
      GoRoute(
        path: '/configuracoes',
        builder: (context, state) => const ConfiguracoesScreen(),
      ),
      GoRoute(
        path: '/mercados',
        builder: (context, state) => const MercadosScreen(),
      ),
      GoRoute(
        path: '/agendamentos',
        builder: (context, state) => const AgendamentosScreen(),
      ),
    ],
  );

  ref.onDispose(goRouter.dispose);
  return goRouter;
});
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/exception/alerta_exception.dart';
import '../providers/dependencias.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _continuar() async {
    final texto = _controller.text.trim();
    try {
      await ref.read(salvarApelidoUseCaseProvider).execute(texto);
      ref.read(apelidoProvider.notifier).state = texto;
      ref.read(onboardingConcluidoProvider.notifier).state = true;
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.mensagem)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final habilitado = _controller.text.trim().isNotEmpty;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppTheme.superficie,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final largo = constraints.maxWidth >= AppTheme.breakpointLargo;
            final conteudo = Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  Center(
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        color: AppTheme.containerPrimario,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        size: 48,
                        color: AppTheme.primario,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Bem-vindo ao Lista Mercado',
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Organize compras e reutilize listas',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppTheme.neutro,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Como podemos te chamar?',
                      labelText: 'Seu apelido',
                    ),
                    onChanged: (_) => setState(() {}),
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) {
                      if (habilitado) _continuar();
                    },
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: habilitado ? _continuar : null,
                      child: const Text('Continuar'),
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            );
            if (largo) {
              return Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: AppTheme.larguraConteudoMax),
                  child: conteudo,
                ),
              );
            }
            return conteudo;
          },
        ),
      ),
    );
  }
}
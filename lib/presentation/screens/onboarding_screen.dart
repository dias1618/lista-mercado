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
    try {
      await ref
          .read(salvarApelidoUseCaseProvider)
          .execute(_controller.text);
      ref.read(onboardingConcluidoProvider.notifier).state = true;
    } on AlertaException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.mensagem)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final habilitado = _controller.text.trim().isNotEmpty;
    return Scaffold(
      backgroundColor: AppTheme.superficie,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.shopping_cart_outlined,
                  size: 72, color: AppTheme.primario),
              const SizedBox(height: 24),
              Text(
                'Bem-vindo ao Lista Mercado',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppTheme.primarioEscuro,
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Como podemos te chamar?',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Seu apelido',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) {
                  if (habilitado) _continuar();
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: habilitado ? _continuar : null,
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primario,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Continuar'),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
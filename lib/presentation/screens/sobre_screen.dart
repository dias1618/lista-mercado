import 'package:flutter/material.dart';

import '../widgets/app_shell.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppShell(
      telaPrincipal: true,
      title: 'Sobre',
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lista Mercado',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Versão 0.1.0'),
            SizedBox(height: 16),
            Text(
              'Monte modelos de compras, reutilize nas idas ao mercado e '
              'acompanhe seu histórico — tudo no seu aparelho, sem login.',
            ),
          ],
        ),
      ),
    );
  }
}
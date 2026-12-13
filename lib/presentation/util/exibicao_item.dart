import '../../domain/entity/preferencias_app.dart';

String formatarQuantidadeNumero(double quantidade) {
  return quantidade == quantidade.roundToDouble()
      ? quantidade.toInt().toString()
      : quantidade.toString();
}

String rotuloQuantidadeUnidade({
  required double quantidade,
  required String unidade,
  required PreferenciasApp preferenciasApp,
}) {
  final numero = formatarQuantidadeNumero(quantidade);
  if (!preferenciasApp.controlePorUnidades) return numero;
  if (unidade.trim().isEmpty) return numero;
  return '$numero $unidade';
}

String rotuloDetalheItem({
  required double quantidade,
  required String unidade,
  required String categoria,
  required PreferenciasApp preferenciasApp,
}) {
  final partes = <String>[
    rotuloQuantidadeUnidade(
      quantidade: quantidade,
      unidade: unidade,
      preferenciasApp: preferenciasApp,
    ),
  ];
  if (preferenciasApp.controlePorCategoria && categoria.trim().isNotEmpty) {
    partes.add(categoria);
  }
  if (partes.length == 1) return partes.first;
  return partes.join(' · ');
}

String unidadeParaGravacao({
  required String unidadeEscolhida,
  required PreferenciasApp preferenciasApp,
}) =>
    preferenciasApp.controlePorUnidades
        ? unidadeEscolhida.trim().toUpperCase()
        : 'UN';

String categoriaParaGravacao({
  required String categoriaEscolhida,
  required PreferenciasApp preferenciasApp,
}) =>
    preferenciasApp.controlePorCategoria ? categoriaEscolhida : 'Outros';
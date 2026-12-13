import '../../domain/entity/preferencias_app.dart';

/// Data do histórico; inclui hora quando não for meia-noite (registros antigos).
String formatarDataHoraCompra(DateTime data) {
  final d = data.day.toString().padLeft(2, '0');
  final m = data.month.toString().padLeft(2, '0');
  final dataCurta = '$d/$m/${data.year}';
  if (data.hour == 0 && data.minute == 0 && data.second == 0) {
    return dataCurta;
  }
  final h = data.hour.toString().padLeft(2, '0');
  final min = data.minute.toString().padLeft(2, '0');
  return '$dataCurta · $h:$min';
}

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
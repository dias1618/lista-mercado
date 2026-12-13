import 'package:flutter/services.dart';

/// Entrada monetária estilo caixa: só dígitos; centavos preenchem da direita.
abstract final class EntradaMonetaria {
  static const int _maxDigitos = 12;

  static final List<TextInputFormatter> formatadores = [
    MascaraMonetariaBr(),
  ];

  /// Rótulo de exibição (lista, detalhe, compra).
  static String exibirReais(double valor) {
    if (valor < 0) {
      return '';
    }
    return 'R\$ ${formatarDeReais(valor)}';
  }

  /// Exibe valor já salvo (reais → texto mascarado).
  static String formatarDeReais(double valor) {
    if (valor < 0) {
      return '';
    }
    final centavos = (valor * 100).round();
    return formatarCentavos(centavos);
  }

  /// Texto mascarado a partir de centavos inteiros (uso da máscara ao digitar).
  static String formatarCentavos(int centavos) {
    return _formatarCentavos(centavos);
  }

  /// Vazio → `null` sem erro.
  static ({double? valor, String? erro}) interpretar(String texto) {
    final centavos = _centavosDoTexto(texto);
    if (centavos == null) {
      return (valor: null, erro: null);
    }
    return (valor: centavos / 100, erro: null);
  }

  static int? _centavosDoTexto(String texto) {
    final digitos = texto.replaceAll(RegExp(r'\D'), '');
    if (digitos.isEmpty) {
      return null;
    }
    return int.tryParse(digitos);
  }

  static String _formatarCentavos(int centavos) {
    final inteiro = centavos ~/ 100;
    final frac = centavos % 100;
    final inteiroFormatado = _milhares(inteiro);
    final fracFormatado = frac.toString().padLeft(2, '0');
    return '$inteiroFormatado,$fracFormatado';
  }

  static String _milhares(int valor) {
    final s = valor.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(s[i]);
    }
    return buffer.toString();
  }
}

/// Máscara BR: cada dígito empurra as casas decimais (123 → 1,23).
class MascaraMonetariaBr extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue valorAntigo,
    TextEditingValue valorNovo,
  ) {
    var digitos = valorNovo.text.replaceAll(RegExp(r'\D'), '');
    if (digitos.length > EntradaMonetaria._maxDigitos) {
      digitos = digitos.substring(digitos.length - EntradaMonetaria._maxDigitos);
    }
    if (digitos.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }
    final centavos = int.parse(digitos);
    final texto = EntradaMonetaria.formatarCentavos(centavos);
    return TextEditingValue(
      text: texto,
      selection: TextSelection.collapsed(offset: texto.length),
    );
  }
}
class CatalogoSistema {
  static const List<String> _categoriasPadrao = [
    'Hortifruti',
    'Carnes e frios',
    'Padaria',
    'Limpeza',
    'Higiene Pessoal',
    'Pet',
    'Bebidas',
    'Mercearia',
  ];

  static const List<String> _unidadesPadrao = [
    'UN',
    'CX',
  ];

  static const int _tamanhoMaximoTexto = 40;

  List<String> get categorias => List.unmodifiable(_categoriasPadrao);

  List<String> get unidades => List.unmodifiable(_unidadesPadrao);

  String normalizarUnidade(String unidade) => unidade.trim().toUpperCase();

  bool unidadeValida(String unidade) {
    final valor = normalizarUnidade(unidade);
    return valor.isEmpty || valor.length <= _tamanhoMaximoTexto;
  }

  bool categoriaValida(String categoria) {
    final valor = categoria.trim();
    return valor.isEmpty || valor.length <= _tamanhoMaximoTexto;
  }
}
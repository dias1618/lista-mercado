class CatalogoSistema {
  static const List<String> _categorias = [
    'Hortifruti',
    'Carnes e frios',
    'Laticínios',
    'Mercearia',
    'Padaria',
    'Bebidas',
    'Limpeza',
    'Higiene pessoal',
    'Pet',
    'Outros',
  ];

  static const List<String> _unidades = [
    'un',
    'kg',
    'g',
    'L',
    'ml',
    'pct',
    'cx',
    'dz',
  ];

  List<String> get categorias => List.unmodifiable(_categorias);

  List<String> get unidades => List.unmodifiable(_unidades);

  bool categoriaValida(String categoria) => _categorias.contains(categoria);

  bool unidadeValida(String unidade) => _unidades.contains(unidade);
}
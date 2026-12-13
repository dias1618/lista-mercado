class PreferenciasApp {
  const PreferenciasApp({
    required this.controlePorCategoria,
    required this.precoNaCompra,
    required this.controlePorUnidades,
  });

  static const padrao = PreferenciasApp(
    controlePorCategoria: true,
    precoNaCompra: true,
    controlePorUnidades: true,
  );

  final bool controlePorCategoria;
  final bool precoNaCompra;
  final bool controlePorUnidades;

  PreferenciasApp copyWith({
    bool? controlePorCategoria,
    bool? precoNaCompra,
    bool? controlePorUnidades,
  }) {
    return PreferenciasApp(
      controlePorCategoria: controlePorCategoria ?? this.controlePorCategoria,
      precoNaCompra: precoNaCompra ?? this.precoNaCompra,
      controlePorUnidades: controlePorUnidades ?? this.controlePorUnidades,
    );
  }
}
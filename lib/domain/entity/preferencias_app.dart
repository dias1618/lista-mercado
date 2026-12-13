class PreferenciasApp {
  const PreferenciasApp({
    required this.controlePorCategoria,
    required this.precoNaCompra,
    required this.controlePorUnidades,
    required this.valorTotalAoConcluir,
  });

  static const padrao = PreferenciasApp(
    controlePorCategoria: true,
    precoNaCompra: true,
    controlePorUnidades: true,
    valorTotalAoConcluir: true,
  );

  final bool controlePorCategoria;
  final bool precoNaCompra;
  final bool controlePorUnidades;
  final bool valorTotalAoConcluir;

  PreferenciasApp copyWith({
    bool? controlePorCategoria,
    bool? precoNaCompra,
    bool? controlePorUnidades,
    bool? valorTotalAoConcluir,
  }) {
    return PreferenciasApp(
      controlePorCategoria: controlePorCategoria ?? this.controlePorCategoria,
      precoNaCompra: precoNaCompra ?? this.precoNaCompra,
      controlePorUnidades: controlePorUnidades ?? this.controlePorUnidades,
      valorTotalAoConcluir:
          valorTotalAoConcluir ?? this.valorTotalAoConcluir,
    );
  }
}
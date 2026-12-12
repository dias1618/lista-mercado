class PreferenciasApp {
  const PreferenciasApp({
    required this.controlePorCategoria,
    required this.precoNaCompra,
    required this.controlePorUnidades,
    required this.agendamentoHabilitado,
  });

  static const padrao = PreferenciasApp(
    controlePorCategoria: true,
    precoNaCompra: true,
    controlePorUnidades: true,
    agendamentoHabilitado: true,
  );

  final bool controlePorCategoria;
  final bool precoNaCompra;
  final bool controlePorUnidades;
  final bool agendamentoHabilitado;

  PreferenciasApp copyWith({
    bool? controlePorCategoria,
    bool? precoNaCompra,
    bool? controlePorUnidades,
    bool? agendamentoHabilitado,
  }) {
    return PreferenciasApp(
      controlePorCategoria: controlePorCategoria ?? this.controlePorCategoria,
      precoNaCompra: precoNaCompra ?? this.precoNaCompra,
      controlePorUnidades: controlePorUnidades ?? this.controlePorUnidades,
      agendamentoHabilitado:
          agendamentoHabilitado ?? this.agendamentoHabilitado,
    );
  }
}
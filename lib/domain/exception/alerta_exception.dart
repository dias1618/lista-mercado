class AlertaException implements Exception {
  AlertaException(this.mensagem);

  final String mensagem;

  @override
  String toString() => mensagem;
}
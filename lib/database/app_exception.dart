/// Erro mostrado ao usuário (falha de conexão, de execução SQL ou registro inexistente)
class AppException implements Exception {
  final String mensagem;
  AppException(this.mensagem);

  @override
  String toString() => mensagem;
}

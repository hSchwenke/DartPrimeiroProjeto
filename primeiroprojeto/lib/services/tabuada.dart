/// Gera a tabuada de multiplicação para um número até 10 (PADRÃO)
///
/// Parâmetros:
///   numero - O número para o qual gerar a tabuada
///
/// Retorna:
///   Uma lista com os resultados da tabuada (multiplicação de 1 a 10)
List<int> gerarTabuada(int numero) {
  List<int> tabuada = [];
  for (int i = 1; i <= 10; i++) {
    tabuada.add(numero * i);
  }
  return tabuada;
}

/// Soma de números pares entre 1 e um número informado pelo usuário.

/// Realiza a soma de todos os números pares entre 1 e N
/// [n] - O número limite superior
/// Retorna a soma dos números pares encontrados
int somaNumersPares(int n) {
  if (n < 2) return 0; // Não há pares entre 1 e 1
  
  int soma = 0;
  
  // Percorre de 2 até N com incremento de 2 (já pula os ímpares)
  for (int i = 2; i <= n; i += 2) {
    soma += i;
  }
  
  return soma;
}
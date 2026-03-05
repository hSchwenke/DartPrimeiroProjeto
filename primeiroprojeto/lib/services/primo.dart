
bool isPrimo(int n) {
  if (n <= 1) {
    return false;
  }

  if (n == 2) {
    return true;
  }

  if (n % 2 == 0) {
    return false;
  }

  // Verifica divisibilidade até a raiz quadrada de n
  for (int i = 3; i * i <= n; i += 2) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

/// Retorna uma lista de todos os números primos até um valor máximo
///
/// Parâmetros:
///   max - O valor máximo para buscar primos
///
/// Retorna:
///   Uma lista de números primos até max
List<int> primosPorIntervalo(int max) {
  if (max < 2) {
    return [];
  }

  List<bool> ehPrimo = List<bool>.filled(max + 1, true);
  ehPrimo[0] = false;
  ehPrimo[1] = false;

  for (int i = 2; i * i <= max; i++) {
    if (ehPrimo[i]) {
      for (int j = i * i; j <= max; j += i) {
        ehPrimo[j] = false;
      }
    }
  }

  List<int> primos = [];
  for (int i = 2; i <= max; i++) {
    if (ehPrimo[i]) {
      primos.add(i);
    }
  }

  return primos;
}

/// Retorna os primeiros n números primos
///
/// Parâmetros:
///   quantidade - A quantidade de números primos a retornar
///
/// Retorna:
///   Uma lista com os primeiros n números primos
List<int> primeirosPrimos(int quantidade) {
  if (quantidade <= 0) {
    return [];
  }

  List<int> primos = [];
  int numero = 2;

  while (primos.length < quantidade) {
    if (isPrimo(numero)) {
      primos.add(numero);
    }
    numero++;
  }

  return primos;
}

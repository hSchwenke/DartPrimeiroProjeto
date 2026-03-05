/// Verifica se uma palavra é um palíndromo
///
/// Um palíndromo é uma palavra que se lê da mesma forma
/// de trás para frente e de frente para trás.
///
/// Parâmetros:
///   palavra - A palavra a ser verificada
///
/// Retorna:
///   true se a palavra é um palíndromo, false caso contrário
bool isPalindromo(String palavra) {
  if (palavra.isEmpty) {
    return true;
  }

  String invertida = palavra.split('').reversed.join('');
  return palavra == invertida;
}

/// Verifica se uma palavra é um palíndromo, ignorando maiúsculas/minúsculas
///
/// Parâmetros:
///   palavra - A palavra a ser verificada
///
/// Retorna:
///   true se a palavra é um palíndromo (case-insensitive), false caso contrário
bool isPalindromeInsensitive(String palavra) {
  if (palavra.isEmpty) {
    return true;
  }

  String palavraLower = palavra.toLowerCase();
  String invertida = palavraLower.split('').reversed.join('');
  return palavraLower == invertida;
}

/// Verifica se uma frase é um palíndromo, ignorando espaços, pontuação e maiúsculas
///
/// Parâmetros:
///   texto - A frase a ser verificada
///
/// Retorna:
///   true se a frase é um palíndromo, false caso contrário
bool isPalindromePhrase(String texto) {
  // Remove espaços, pontuação e converte para minúsculas
  String limpo = texto.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  if (limpo.isEmpty) {
    return true;
  }

  String invertido = limpo.split('').reversed.join('');
  return limpo == invertido;
}

/// Retorna a versão invertida de uma palavra
///
/// Parâmetros:
///   palavra - A palavra a ser invertida
///
/// Retorna:
///   A palavra de trás para frente
String inverterPalavra(String palavra) {
  return palavra.split('').reversed.join('');
}

/// Encontra todas as subpalavras que são palíndromos em uma palavra
///
/// Parâmetros:
///   palavra - A palavra a ser analisada
///
/// Retorna:
///   Uma lista de subpalavras que são palíndromos
List<String> encontrarSubpalavrasPalindromas(String palavra) {
  Set<String> palindromos = {};

  for (int i = 0; i < palavra.length; i++) {
    for (int j = i + 1; j <= palavra.length; j++) {
      String subpalavra = palavra.substring(i, j);
      if (isPalindromeInsensitive(subpalavra) && subpalavra.length > 1) {
        palindromos.add(subpalavra.toLowerCase());
      }
    }
  }

  return palindromos.toList()..sort();
}

/// Calcula o Índice de Massa Corporal (IMC)
///
/// Fórmula: IMC = peso (kg) / altura² (m²)
///
/// Parâmetros:
///   peso - O peso em quilogramas
///   altura - A altura em metros
///
/// Retorna:
///   O IMC calculado como um número decimal
double calcularIMC(double peso, double altura) {
  if (altura <= 0) {
    throw ArgumentError('A altura deve ser maior que zero');
  }
  if (peso <= 0) {
    throw ArgumentError('O peso deve ser maior que zero');
  }

  return peso / (altura * altura);
}

/// Classifica o IMC de acordo com os padrões da OMS
///
/// Classificações:
///   - IMC < 18.5: Abaixo do peso
///   - 18.5 ≤ IMC < 25: Peso normal
///   - 25 ≤ IMC < 30: Sobrepeso
///   - 30 ≤ IMC < 35: Obesidade Grau 1
///   - 35 ≤ IMC < 40: Obesidade Grau 2
///   - IMC ≥ 40: Obesidade Grau 3
///
/// Parâmetros:
///   imc - O valor do IMC
///
/// Retorna:
///   A classificação do IMC como string
String classificarIMC(double imc) {
  if (imc < 18.5) {
    return 'Abaixo do peso';
  } else if (imc < 25) {
    return 'Peso normal';
  } else if (imc < 30) {
    return 'Sobrepeso';
  } else if (imc < 35) {
    return 'Obesidade Grau 1';
  } else if (imc < 40) {
    return 'Obesidade Grau 2';
  } else {
    return 'Obesidade Grau 3';
  }
}

/// Retorna uma string formatada com o cálculo e classificação do IMC
///
/// Parâmetros:
///   peso - O peso em quilogramas
///   altura - A altura em metros
///   casas - Número de casas decimais (padrão: 2)
///
/// Retorna:
///   Uma string formatada com o IMC e sua classificação
String formatarResultadoIMC(double peso, double altura, {int casas = 2}) {
  double imc = calcularIMC(peso, altura);
  String imcFormatado = imc.toStringAsFixed(casas);
  String classificacao = classificarIMC(imc);

  return 'IMC: $imcFormatado - $classificacao';
}

/// Calcula quanto de peso precisa ganhar ou perder para alcançar o IMC normal
///
/// Parâmetros:
///   peso - O peso atual em quilogramas
///   altura - A altura em metros
///
/// Retorna:
///   Um Map com as informações:
///     'pesoAtual': peso atual
///     'pesoMinimoIdeal': peso mínimo para IMC 18.5
///     'pesoMaximoIdeal': peso máximo para IMC 25
///     'necessariaPerdaGanho': valor negativo = perder, positivo = ganhar
Map<String, double> calcularVariacaoPeso(double peso, double altura) {
  if (altura <= 0) {
    throw ArgumentError('A altura deve ser maior que zero');
  }

  double pesoMinimoIdeal = 18.5 * (altura * altura);
  double pesoMaximoIdeal = 25 * (altura * altura);
  double variacao = 0;

  if (peso < pesoMinimoIdeal) {
    variacao = pesoMinimoIdeal - peso;
  } else if (peso > pesoMaximoIdeal) {
    variacao = -(peso - pesoMaximoIdeal);
  }

  return {
    'pesoAtual': peso,
    'pesoMinimoIdeal': pesoMinimoIdeal,
    'pesoMaximoIdeal': pesoMaximoIdeal,
    'necessariaPerdaGanho': variacao,
  };
}

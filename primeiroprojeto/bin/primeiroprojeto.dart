import 'package:primeiroprojeto/services/services.dart';
import 'dart:io';

void main(List<String> arguments) {
  print("\nBem Vindo ao Dart!\n");

  int opcao = 0;

  while (opcao != 8) {

  print("\nSelecione uma das opções abaixo:\n");
  print("1 - Soma de pares");
  print("2 - Calculo Fatorial");
  print("3 - Verificar Nº Primo");
  print("4 - Verificar Palindromo");
  print("5 - Conversao de Temperatura");
  print("6 - Calculadora de IMC");
  print("7 - Tabuada");
  print("8 - Sair\n");
  
  
  opcao = int.parse(stdin.readLineSync()!);

  switch(opcao){
    case 1:
      print("Insira um valor: \n");
      int n = int.parse(stdin.readLineSync()!);
      int resultado = somaNumersPares(n);
      print("\nResultado: $resultado\n");
      break;

    case 2:
      print("Insira um valor: \n");
      int n = int.parse(stdin.readLineSync()!);
      int resultado = fatorial(n);
      print("\nResultado: $resultado\n");
      break;
    case 3:
      print("Insira um valor:\n");
      int n = int.parse(stdin.readLineSync()!);
      bool resultado = isPrimo(n);
      print("\nResultado: $resultado\n");
      break;
    case 4:
      print("Insira uma palavra:\n");
      String palavra = stdin.readLineSync()!;
      bool resultado = isPalindromeInsensitive(palavra);
      print("\nResultado: $resultado\n");
      break;
    case 5:
      print("Insira a temperatura em Celsius: \n");
      double celsius = double.parse(stdin.readLineSync()!);
      double fahrenheit = celsiusParaFahrenheit(celsius);
      print("\nResultado: $fahrenheit°F\n");
      break;
    case 6:
      print("Insira o peso (kg): \n");
      double peso = double.parse(stdin.readLineSync()!);
      print("Insira a altura (m (Ex: 1.75))): \n");
      double altura = double.parse(stdin.readLineSync()!);
      String resultado = formatarResultadoIMC(peso, altura);
      print("\nResultado: $resultado\n");
      break;
    case 7:
      print("Insira um número para gerar a tabuada:\n");
      int numero = int.parse(stdin.readLineSync()!);
      List<int> tabuada = gerarTabuada(numero);
      print("\nTabuada do $numero:");
      for (int i = 0; i < tabuada.length; i++) {
        print("$numero × ${i + 1} = ${tabuada[i]}");
      }
      break;
    case 8:
      print("Saindo do Programa...");
      break;
    default:
      print("Opção Inválida! Tente Novamente.\n");
  }
  }

  print("Programa Encerrado!");
}
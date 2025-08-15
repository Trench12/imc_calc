import 'dart:io';

import 'package:imc_calc/classes/pessoa.dart';

void receberDados() {
  var p = Pessoa();

  stdout.write("Digite o nome: ");
  p.nome = stdin.readLineSync();

  stdout.write("Digite o peso (kg): ");
  var valor = double.tryParse(stdin.readLineSync() ?? '');

  if (valor == null) {
    print("Valor inválido! Digite um número válido.");
  } else {
    p.peso = valor;
  }

  stdout.write("Digite a altura (m): ");
  valor = double.tryParse(stdin.readLineSync() ?? '');

  if (valor == null) {
    print("Valor inválido! Digite um número válido.");
  } else {
    p.altura = valor;
  }

  print("\n--- Dados da Pessoa ---");
  print("Nome: ${p.nome}");
  print("Peso: ${p.peso} kg");
  print("Altura: ${p.altura} m");
  var imc = p.imc();
  if (imc != null) {
    print("IMC: ${imc.toStringAsFixed(2)}");
    if (imc < 18.5) {
      print("Classificação: Abaixo do peso");
    } else if (imc < 24.9) {
      print("Classificação: Peso normal");
    } else if (imc < 29.9) {
      print("Classificação: Sobrepeso");
    } else {
      print("Classificação: Obesidade");
    }
  } else {
    print("Não foi possível calcular o IMC (dados inválidos).");
  }
}

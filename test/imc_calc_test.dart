import 'package:imc_calc/classes/pessoa.dart';
import 'package:imc_calc/imc_calc.dart';
import 'package:test/test.dart';

void main() {
  test('Calcular IMC corretamente', () {
    var pessoa = Pessoa();
    pessoa.peso = 70; // kg
    pessoa.altura = 1.75; // metros

    var imc = pessoa.imc();

    expect(imc, isNotNull);
    expect(imc, closeTo(22.86, 0.01)); // tolerância de 0.01
  });
}

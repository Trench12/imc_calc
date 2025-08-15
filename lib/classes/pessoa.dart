class Pessoa {
  static String? _nome;
  static double? _peso;
  static double? _altura;

  // Getter e Setter para nome
  String? get nome => _nome;
  set nome(String? valor) => _nome = valor;

  // Getter e Setter para peso
  double? get peso => _peso;
  set peso(double? valor) => _peso = valor;

  // Getter e Setter para altura
  double? get altura => _altura;
  set altura(double? valor) => _altura = valor;

  double? imc() {
    if (_peso != null && _altura! > 0) {
      return _peso! / (_altura! * _altura!);
    }
    return 0;
  }
}

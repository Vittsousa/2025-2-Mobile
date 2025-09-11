import 'dart:io';

void main() {
  try {
    print("Digite o comprimento dos três lados do triângulo:");
    double a = double.parse(stdin.readLineSync()!);
    double b = double.parse(stdin.readLineSync()!);
    double c = double.parse(stdin.readLineSync()!);

    if (a + b > c && a + c > b && b + c > a) {
      if (a == b && b == c) {
        print("Triângulo Equilátero");
      } else if (a == b || a == c || b == c) {
        print("Triângulo Isósceles");
      } else {
        print("Triângulo Escaleno");
      }
    } else {
      print("Os valores fornecidos não formam um triângulo.");
    }
  } catch (e) {
    print("Entrada inválida. Por favor, digite números.");
  }
}
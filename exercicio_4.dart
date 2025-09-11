import 'dart:io';

void main() {
  try {
    double nota1 = double.parse(stdin.readLineSync()!);
    double nota2 = double.parse(stdin.readLineSync()!);
    double media = (nota1 + nota2) / 2;

    if (media >= 7.0) {
      print('Aprovado');
    } else if (media >= 4.0) {
      print('Recuperação');
    } else {
      print('Reprovado');
    }
  } catch (e) {
    print('Entrada inválida.');
  }
}
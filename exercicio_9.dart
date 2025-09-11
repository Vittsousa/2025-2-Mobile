import 'dart:io';

void main() {
  try {
    stdout.write("Digite o salário mensal: ");
    double salario = double.parse(stdin.readLineSync()!);
    double imposto = 0.0;

    if (salario <= 1903.98) {
      imposto = 0.0;
    } else if (salario <= 2826.65) {
      imposto = salario * 0.075;
    } else if (salario <= 3751.05) {
      imposto = salario * 0.15;
    } else if (salario <= 4664.68) {
      imposto = salario * 0.225;
    } else {
      imposto = salario * 0.275;
    }
    
    print("O valor do imposto a ser pago é: R\$ ${imposto.toStringAsFixed(2)}");
    
  } catch (e) {
    print("Entrada inválida. Por favor, digite um número.");
  }
}
import 'dart:io';

void main() {
  stdout.write('Digite o valor da compra: R\$ ');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Valor inválido.');
    return;
  }

  double? valorCompra = double.tryParse(input.replaceAll(',', '.'));
  if (valorCompra == null) {
    print('Entrada inválida. Digite um número válido.');
    return;
  }

  if (valorCompra > 100) {
    double desconto = valorCompra * 0.10;
    double valorFinal = valorCompra - desconto;
    print('Compra acima de R\$ 100,00.');
    print('Desconto de 10% aplicado: R\$ ${desconto.toStringAsFixed(2)}');
    print('Valor final: R\$ ${valorFinal.toStringAsFixed(2)}');
  } else {
    print('Compra abaixo de R\$ 100,00.');
    print('Valor final: R\$ ${valorCompra.toStringAsFixed(2)}');
  }
}

import 'dart:io';

void main() {
  double saldo = 1000.0;
  bool continuar = true;

  while (continuar) {
    print("\n--- Caixa Eletrônico ---");
    print("1. Saldo");
    print("2. Saque");
    print("3. Depósito");
    print("4. Sair");
    stdout.write("Escolha uma opção: ");

    try {
      int opcao = int.parse(stdin.readLineSync()!);

      switch (opcao) {
        case 1:
          print("Seu saldo atual é de R\$ ${saldo.toStringAsFixed(2)}.");
          break;
        case 2:
          stdout.write("Digite o valor para saque: ");
          double valorSaque = double.parse(stdin.readLineSync()!);
          if (valorSaque > saldo) {
            print("Saldo insuficiente.");
          } else if (valorSaque <= 0) {
            print("Valor de saque inválido.");
          } else {
            saldo -= valorSaque;
            print("Saque de R\$ ${valorSaque.toStringAsFixed(2)} realizado com sucesso.");
            print("Novo saldo: R\$ ${saldo.toStringAsFixed(2)}.");
          }
          break;
        case 3:
          stdout.write("Digite o valor para depósito: ");
          double valorDeposito = double.parse(stdin.readLineSync()!);
          if (valorDeposito <= 0) {
            print("Valor de depósito inválido.");
          } else {
            saldo += valorDeposito;
            print("Depósito de R\$ ${valorDeposito.toStringAsFixed(2)} realizado com sucesso.");
            print("Novo saldo: R\$ ${saldo.toStringAsFixed(2)}.");
          }
          break;
        case 4:
          print("Saindo do sistema. Obrigado!");
          continuar = false;
          break;
        default:
          print("Opção inválida.");
      }
    } on FormatException {
      print("Opção inválida. Por favor, digite um número.");
    }
  }
}
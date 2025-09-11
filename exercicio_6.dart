import 'dart:io';

void main() {
  print("1. Salada Completa - R\$ 25.50");
  print("2. Lasanha à Bolonhesa - R\$ 45.00");
  print("3. Filé de Frango Grelhado - R\$ 32.75");
  print("4. Estrogonofe de Carne - R\$ 48.90");

  try {
    int escolha = int.parse(stdin.readLineSync()!);

    switch (escolha) {
      case 1:
        print("Salada Completa - R\$ 25.50");
        break;
      case 2:
        print("Lasanha à Bolonhesa - R\$ 45.00");
        break;
      case 3:
        print("Filé de Frango Grelhado - R\$ 32.75");
        break;
      case 4:
        print("Estrogonofe de Carne - R\$ 48.90");
        break;
      default:
        print("Opção inválida.");
    }
  } catch (e) {
    print("Opção inválida.");
  }
}
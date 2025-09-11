import 'dart:io';

void main() {
  stdout.write("Qual sua idade?: ");
  int idade = int.parse(stdin.readLineSync()!);

    if (idade >= 16){
        print("Voce pode votar este ano.");
    }
    else {
        print("Voce NAO pode votar este ano.");
    }

}
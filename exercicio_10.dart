import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  final numeroSecreto = random.nextInt(100) + 1;
  int tentativas = 0;
  int palpite;

  print("Tente adivinhar o número entre 1 e 100.");

  do {
    stdout.write("Digite seu palpite: ");
    try {
      palpite = int.parse(stdin.readLineSync()!);
      tentativas++;
      
      if (palpite != numeroSecreto) {
        print(palpite > numeroSecreto ? "Muito alto!" : "Muito baixo!");
      }
    } on FormatException {
      print("Entrada inválida. Tente novamente.");
      palpite = 0;
    }
  } while (palpite != numeroSecreto);

  print("\nParabéns! Você acertou o número em $tentativas tentativas.");
}
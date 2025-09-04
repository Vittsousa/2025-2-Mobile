import 'dart:io';

void main() {
  // Lista para armazenar os alunos cadastrados
  List<String> alunos = [];

  while (true) {
    // Solicita o nome do aluno
    print('Digite o nome do aluno:');
    String nome = stdin.readLineSync() ?? '';

    // Adiciona o nome à lista
    alunos.add(nome);

    // Pergunta ao usuário se quer cadastrar outro aluno
    print('Deseja cadastrar outro aluno? (S/N)');
    String resposta = stdin.readLineSync() ?? '';

    // Se a resposta for "N", o loop é interrompido
    if (resposta.toUpperCase() == 'N') {
      break;
    }
  }

  // Exibe os alunos cadastrados
  print('\nAlunos cadastrados:');
  for (var aluno in alunos) {
    print(aluno);
  }
}

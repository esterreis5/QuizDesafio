import 'dart:io';
import 'package:quiz_desafio/perguntas.dart';

void main() {
  print('=========================================');
  print('⚡ BEM-VINDO AO ELETRO QUIZ DART! ⚡');
  print('=========================================');

  String nomeJogador = '';
  while (nomeJogador.trim().isEmpty) {
    stdout.write('Digite o seu nome para começar: ');
    nomeJogador = stdin.readLineSync() ?? '';
    if (nomeJogador.trim().isEmpty) {
      print('⚠️ O nome não pode ficar em branco. Tente novamente.');
    }
  }

  print('\nOlá, $nomeJogador! Responda às 5 perguntas sobre Eletrônica.\n');

  List<Map<String, dynamic>> perguntas = obterPerguntas();
  int acertos = 0;
  List<String> opcoesValidas = ['A', 'B', 'C', 'D'];

  for (int i = 0; i < perguntas.length; i++) {
    var questao = perguntas[i];

    print('-----------------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}:');
    print(questao['pergunta']);
    print('');

    for (String alternativa in questao['alternativas']) {
      print('  $alternativa');
    }
    print('');

    String respostaUsuario = '';
    while (true) {
      stdout.write('$nomeJogador, qual a sua resposta (A, B, C ou D)? ');
      String? entrada = stdin.readLineSync();

      if (entrada != null) {
        respostaUsuario = entrada.trim().toUpperCase();
        if (opcoesValidas.contains(respostaUsuario)) {
          break;
        }
      }
      print('❌ Opção inválida! Digite apenas A, B, C ou D.\n');
    }

    String respostaCorreta = questao['correta'];
    if (respostaUsuario == respostaCorreta) {
      print('✅ Parabéns, $nomeJogador! Resposta correta!\n');
      acertos++;
    } else {
      print('❌ Resposta incorreta, $nomeJogador.');
      print('💡 A alternativa correta era: $respostaCorreta\n');
    }
  }

  print('=========================================');
  print('🏁 FIM DO QUIZ, $nomeJogador!');
  print('📊 Pontuação final: $acertos de ${perguntas.length} perguntas corretas.');
  print(gerarMensagemDesempenho(nomeJogador, acertos, perguntas.length));
  print('=========================================');
}

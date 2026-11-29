List<Map<String, dynamic>> obterPerguntas() {
  return [
    {
      'pergunta': 'Qual componente eletrônico tem como função principal limitar a passagem de corrente elétrica em um circuito?',
      'alternativas': [
        'A) Capacitor',
        'B) Resistor',
        'C) Indutor',
        'D) Diodo'
      ],
      'correta': 'B'
    },
    {
      'pergunta': 'De acordo com a Primeira Lei de Ohm, qual é a fórmula correta para calcular a Tensão elétrica (V)?',
      'alternativas': [
        'A) V = R / I',
        'B) V = I / R',
        'C) V = R * I',
        'D) V = P * I'
      ],
      'correta': 'C'
    },
    {
      'pergunta': 'Qual componente permite que a corrente elétrica passe em apenas um único sentido?',
      'alternativas': [
        'A) Diodo',
        'B) Potenciômetro',
        'C) Transformador',
        'D) Fusível'
      ],
      'correta': 'A'
    },
    {
      'pergunta': 'Qual é a unidade de medida da capacitância elétrica?',
      'alternativas': [
        'A) Ohm (Ω)',
        'B) Henry (H)',
        'C) Watt (W)',
        'D) Farad (F)'
      ],
      'correta': 'D'
    },
    {
      'pergunta': 'O que significa a sigla LED em eletrônica?',
      'alternativas': [
        'A) Light Energy Device (Dispositivo de Energia Luminosa)',
        'B) Light Emitting Diode (Diodo Emissor de Luz)',
        'C) Low Electric Discharge (Baixa Descarga Elétrica)',
        'D) Linear Electronic Driver (Driver Eletrônico Linear)'
      ],
      'correta': 'B'
    },
  ];
}

String gerarMensagemDesempenho(String nome, int acertos, int total) {
  if (acertos == total) {
    return '⚡ Tensão máxima, $nome! Você gabaritou o quiz!';
  } else if (acertos >= 3) {
    return '🔌 Muito bem, $nome! Você mandou bem nos circuitos!';
  } else if (acertos >= 1) {
    return '🔋 Bom começo, $nome! Continue estudando eletrônica para melhorar.';
  } else {
    return '💥 Curto-circuito, $nome! Revise os conceitos e tente novamente.';
  }
}

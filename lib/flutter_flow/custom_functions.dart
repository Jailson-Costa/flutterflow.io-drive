import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';
import "package:utility_functions_library_8g4bud/backend/schema/structs/index.dart"
    as utility_functions_library_8g4bud_data_schema;
import 'package:utility_functions_library_8g4bud/flutter_flow/custom_functions.dart'
    as utility_functions_library_8g4bud_functions;

/// Formata valor numérico em moeda brasileira (R$).
String? formatarMoeda(double? valor) {
// Custom Function para formatar valores em Real (R$). Assim, quando você salvar ou exibir o valor de uma viagem, ele já aparece no formato correto.
  if (valor == null) return null;
  final formatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  return formatter.format(valor);
}

String? saudacaoDoDia(DateTime? horario) {
  // Crie uma Custom Function chamada saudacaoDoDia.Name: saudacaoDoDiaDescription: "Retorna uma saudação com base no horário atual (Bom dia, Boa tarde, Boa noite)."Return Type: StringParameters: (nenhum)
  {
    final horaAtual = DateTime.now().hour;
    if (horaAtual < 12) {
      return 'Bom dia';
    } else if (horaAtual < 18) {
      return 'Boa tarde';
    } else {
      return 'Boa noite';
    }
  }
}

/// Transforma o texto em letras maiúsculas
String? textoMaiusculo(String? texto) {
  // Transforma um texto em letras maiúsculas
  if (texto == null) return null;
  return texto.toUpperCase();
}

String? formatarMoedaBRL(String valorNaoFormatado) {
  if (valorNaoFormatado == null || valorNaoFormatado.isEmpty) {
    return '';
  }

  // 1. Limpa a string de entrada, removendo tudo que não for dígito (0-9).
  //    Ex: "R$ 1.23a,45" se torna "12345"
  String apenasDigitos = valorNaoFormatado.replaceAll(RegExp(r'[^0-9]'), '');

  // Se após a limpeza não sobrar nenhum dígito, retorna uma string vazia.
  if (apenasDigitos.isEmpty) {
    return '';
  }

  // 2. Converte a string de dígitos para um valor numérico (double).
  //    Como estamos lidando com centavos, dividimos por 100.
  //    Ex: "12345" se torna 123.45
  double valorDouble = double.parse(apenasDigitos) / 100;

  // 3. Cria uma instância do formatador de moeda para o padrão brasileiro (pt_BR).
  //    locale: 'pt_BR' -> Usa ponto como separador de milhar e vírgula para decimal.
  //    symbol: 'R$'   -> Define o símbolo da moeda.
  //    decimalDigits: 2 -> Garante que sempre teremos duas casas decimais.
  final formatador =
      NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$', decimalDigits: 2);

  // 4. Formata o valor double e retorna a string formatada.
  //    Ex: 123.45 se torna "R$ 123,45"
  return formatador.format(valorDouble);
}

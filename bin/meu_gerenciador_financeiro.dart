import 'dart:convert' show utf8;
import 'dart:io';

import 'package:meu_gerenciador_financeiro/models/movimentacao.dart';
import 'package:meu_gerenciador_financeiro/services/gerenciador_financeiro.dart';

Future<void> main() async {
  final gerenciador = GerenciadorFinanceiro();
  var executando = true;

  print('\n====================================');
  print('     MEU GERENCIADOR FINANCEIRO');
  print('====================================');
  print('Bem-vindo! Organize seu dinheiro aqui.');

  while (executando) {
    print('\n----------- MENU PRINCIPAL -----------');
    print('1 - Cadastrar movimentação');
    print('2 - Consultar movimentações');
    print('3 - Filtrar movimentações');
    print('4 - Remover movimentação');
    print('5 - Resumo financeiro');
    print('0 - Sair');

    stdout.write('\nEscolha uma opção: ');
    final opcao = stdin.readLineSync(encoding: utf8)?.trim();

    switch (opcao) {
      case '1':
        stdout.write('\nDescrição: ');
        final descricao = stdin.readLineSync(encoding: utf8)?.trim() ?? '';

        stdout.write('Valor: ');
        final entradaValor = stdin.readLineSync(encoding: utf8)?.trim() ?? '';
        final valor = double.tryParse(entradaValor.replaceAll(',', '.'));

        stdout.write('Tipo (1 - Receita / 2 - Despesa): ');
        final entradaTipo = stdin.readLineSync(encoding: utf8)?.trim();

        stdout.write('Categoria: ');
        final categoria = stdin.readLineSync(encoding: utf8)?.trim() ?? '';

        try {
          if (descricao.isEmpty || categoria.isEmpty) {
            throw ArgumentError('Descrição e categoria são obrigatórias.');
          }

          if (valor == null || !valor.isFinite || valor <= 0) {
            throw ArgumentError('Digite um valor positivo válido.');
          }

          final String tipo;
          if (entradaTipo == '1') {
            tipo = 'receita';
          } else if (entradaTipo == '2') {
            tipo = 'despesa';
          } else {
            throw ArgumentError('Escolha 1 para receita ou 2 para despesa.');
          }

          gerenciador.cadastrar(
            descricao: descricao,
            valor: valor,
            tipo: tipo,
            categoria: categoria,
          );

          print('Movimentação cadastrada com sucesso!');
        } catch (e) {
          print('Erro no cadastro: $e');
        }
        break;

      case '2':
        _exibirMovimentacoes(gerenciador.movimentacoes);
        break;

      case '3':
        print('\n1 - Filtrar por tipo');
        print('2 - Filtrar por categoria');
        stdout.write('Escolha: ');
        final filtro = stdin.readLineSync(encoding: utf8)?.trim();

        List<Movimentacao> resultados = [];

        if (filtro == '1') {
          print('1 - Receita');
          print('2 - Despesa');
          stdout.write('Tipo: ');
          final tipo = stdin.readLineSync(encoding: utf8)?.trim();

          if (tipo == '1') {
            resultados = gerenciador.filtrarPorTipo('receita');
          } else if (tipo == '2') {
            resultados = gerenciador.filtrarPorTipo('despesa');
          } else {
            print('Tipo inválido.');
            break;
          }
        } else if (filtro == '2') {
          stdout.write('Categoria: ');
          final categoria = stdin.readLineSync(encoding: utf8)?.trim() ?? '';

          if (categoria.isEmpty) {
            print('Informe uma categoria.');
            break;
          }

          resultados = gerenciador.filtrarPorCategoria(categoria);
        } else {
          print('Opção inválida.');
          break;
        }

        _exibirMovimentacoes(resultados);
        break;

      case '4':
        stdout.write('ID para remover: ');
        final id = int.tryParse(
          stdin.readLineSync(encoding: utf8)?.trim() ?? '',
        );

        if (id == null || id <= 0) {
          print('ID inválido.');
        } else if (gerenciador.remover(id)) {
          print('Movimentação removida!');
        } else {
          print('Movimentação não encontrada.');
        }
        break;

      case '5':
        print('\nCalculando resumo financeiro...');
        await Future.delayed(const Duration(milliseconds: 500));

        print('\n=== RESUMO FINANCEIRO ===');
        print('Receitas: R\$ ${gerenciador.totalReceitas.toStringAsFixed(2)}');
        print('Despesas: R\$ ${gerenciador.totalDespesas.toStringAsFixed(2)}');
        print('Saldo: R\$ ${gerenciador.saldo.toStringAsFixed(2)}');
        print('\nGastos por categoria:');

        final gastos = gerenciador.gastosPorCategoria;
        if (gastos.isEmpty) {
          print('Nenhuma despesa cadastrada.');
        } else {
          gastos.forEach((categoria, total) {
            print('$categoria: R\$ ${total.toStringAsFixed(2)}');
          });
        }
        break;

      case '0':
        executando = false;
        print('Obrigado por usar nosso gerenciador!');
        break;

      default:
        print('Opção inválida. Tente novamente.');
    }
  }
}

void _exibirMovimentacoes(List<Movimentacao> movimentacoes) {
  if (movimentacoes.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }

  for (final m in movimentacoes) {
    print(
      'ID: ${m.id} | ${m.descricao} | '
      'R\$ ${m.valor.toStringAsFixed(2)} | '
      '${m.tipo} | ${m.categoria}',
    );
  }
}

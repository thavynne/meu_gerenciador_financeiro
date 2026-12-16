import 'package:meu_gerenciador_financeiro/services/gerenciador_financeiro.dart';
import 'package:test/test.dart';

void main() {
  late GerenciadorFinanceiro gerenciador;

  setUp(() {
    gerenciador = GerenciadorFinanceiro();
  });

  test('cadastra receita e calcula total', () {
    gerenciador.cadastrar(
      descricao: 'Salario',
      valor: 1500,
      tipo: 'receita',
      categoria: 'Trabalho',
    );

    expect(gerenciador.movimentacoes.length, 1);
    expect(gerenciador.totalReceitas, 1500);
    expect(gerenciador.saldo, 1500);
  });

  test('calcula despesas e saldo', () {
    gerenciador.cadastrar(
      descricao: 'Salario',
      valor: 1500,
      tipo: 'receita',
      categoria: 'Trabalho',
    );
    gerenciador.cadastrar(
      descricao: 'Mercado',
      valor: 120,
      tipo: 'despesa',
      categoria: 'Alimentacao',
    );

    expect(gerenciador.totalDespesas, 120);
    expect(gerenciador.saldo, 1380);
    expect(gerenciador.gastosPorCategoria['Alimentacao'], 120);
  });

  test('remove movimentacao pelo ID', () {
    gerenciador.cadastrar(
      descricao: 'Mercado',
      valor: 120,
      tipo: 'despesa',
      categoria: 'Alimentacao',
    );

    expect(gerenciador.remover(1), isTrue);
    expect(gerenciador.movimentacoes, isEmpty);
    expect(gerenciador.remover(1), isFalse);
  });

  test('filtra por tipo e categoria', () {
    gerenciador.cadastrar(
      descricao: 'Salario',
      valor: 1500,
      tipo: 'receita',
      categoria: 'Trabalho',
    );
    gerenciador.cadastrar(
      descricao: 'Mercado',
      valor: 120,
      tipo: 'despesa',
      categoria: 'Alimentacao',
    );

    expect(gerenciador.filtrarPorTipo('despesa').length, 1);
    expect(gerenciador.filtrarPorCategoria('alimentacao').length, 1);
  });

  test('rejeita valor negativo', () {
    expect(
      () => gerenciador.cadastrar(
        descricao: 'Teste',
        valor: -10,
        tipo: 'despesa',
        categoria: 'Teste',
      ),
      throwsArgumentError,
    );
  });
}

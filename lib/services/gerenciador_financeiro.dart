import '../models/movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  List<Movimentacao> get movimentacoes => List.unmodifiable(_movimentacoes);

  void cadastrar({
    required String descricao,
    required double valor,
    required String tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }

    if (categoria.trim().isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }

    if (!valor.isFinite || valor <= 0) {
      throw ArgumentError('O valor deve ser positivo e finito.');
    }

    if (tipo != 'receita' && tipo != 'despesa') {
      throw ArgumentError('Tipo de movimentação inválido.');
    }

    final movimentacao = Movimentacao(
      id: _proximoId++,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipo,
      categoria: categoria.trim(),
    );

    _movimentacoes.add(movimentacao);
  }

  bool remover(int id) {
    final indice = _movimentacoes.indexWhere(
      (movimentacao) => movimentacao.id == id,
    );

    if (indice == -1) {
      return false;
    }

    _movimentacoes.removeAt(indice);
    return true;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    return _movimentacoes
        .where((movimentacao) => movimentacao.tipo == tipo)
        .toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return _movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.categoria.toLowerCase() ==
              categoria.trim().toLowerCase(),
        )
        .toList();
  }

  double get totalReceitas => _movimentacoes
      .where((movimentacao) => movimentacao.tipo == 'receita')
      .fold(0.0, (total, movimentacao) => total + movimentacao.valor);

  double get totalDespesas => _movimentacoes
      .where((movimentacao) => movimentacao.tipo == 'despesa')
      .fold(0.0, (total, movimentacao) => total + movimentacao.valor);

  double get saldo => totalReceitas - totalDespesas;

  Map<String, double> get gastosPorCategoria {
    final Map<String, double> gastos = {};

    for (final movimentacao in _movimentacoes) {
      if (movimentacao.tipo == 'despesa') {
        gastos.update(
          movimentacao.categoria,
          (total) => total + movimentacao.valor,
          ifAbsent: () => movimentacao.valor,
        );
      }
    }

    return gastos;
  }
}

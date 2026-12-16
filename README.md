# Meu Gerenciador Financeiro

**Integrante:** Thavynne
**Trilha:** Desenvolvimento Mobile
**Linguagem:** Dart

## Sobre o projeto

O Meu Gerenciador Financeiro é um programa desenvolvido em Dart para auxiliar no controle de receitas e despesas. O sistema funciona pelo terminal e permite registrar, consultar, filtrar e remover movimentações financeiras, além de apresentar um resumo dos valores cadastrados.

As movimentações são armazenadas em memória durante a execução do programa, sem a necessidade de banco de dados ou APIs externas.

## Funcionalidades

- Cadastro de receitas e despesas.
- Identificação única para cada movimentação.
- Consulta de todas as movimentações cadastradas.
- Filtros por tipo de movimentação ou categoria.
- Remoção de movimentações pelo identificador.
- Resumo financeiro com total de receitas, despesas e saldo.
- Agrupamento dos gastos por categoria.
- Validação dos dados informados pelo usuário.
- Exibição dos valores em reais com duas casas decimais.
- Simulação de carregamento do resumo financeiro usando programação assíncrona.

## Tecnologias e conceitos utilizados

- Dart.
- Classes, atributos e construtores.
- Listas (`List`) e mapas (`Map`).
- Funções, condicionais e estruturas de repetição.
- Programação assíncrona com `Future`, `async`, `await` e `Future.delayed`.
- Tratamento de erros com `try/catch`.
- Testes automatizados.

## Estrutura do projeto

- `bin/meu_gerenciador_financeiro.dart`: código principal e menu interativo.
- `lib/models/movimentacao.dart`: classe que representa uma movimentação financeira.
- `lib/services/gerenciador_financeiro.dart`: regras de cadastro, remoção, filtros e cálculos financeiros.
- `test/meu_gerenciador_financeiro_test.dart`: testes automatizados.

## Como executar

É necessário ter o Dart instalado.

1. Abra o terminal na pasta do projeto.

2. Execute o comando para obter as dependências:

   ```bash
   dart pub get
   ```

3. Execute o programa:

   ```bash
   dart run
   ```

## Como executar os testes

Na pasta do projeto, execute:

```bash
dart test
```

Para verificar possíveis problemas no código, utilize:

```bash
dart analyze
```

## Uso de inteligência artificial

A inteligência artificial foi utilizada como apoio durante o desenvolvimento, auxiliando na organização do código, na identificação e correção de problemas e na elaboração dos testes.

As sugestões foram analisadas e adaptadas durante o desenvolvimento. O funcionamento foi verificado por meio da execução do programa no terminal, da análise estática com `dart analyze` e dos testes automatizados com `dart test`.

## Observação

Os dados cadastrados permanecem disponíveis apenas enquanto o programa está em execução. Ao encerrar o sistema, as movimentações são perdidas, conforme a proposta do projeto.

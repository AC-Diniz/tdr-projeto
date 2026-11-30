# Confere linhas, valores ausentes e soma por ano

Confere linhas, valores ausentes e soma por ano

## Uso

``` r
gerar_conferencia(dados_internacoes = empilhar_internacoes())
```

## Argumentos

- dados_internacoes:

  Tabela ampla empilhada com coluna `ano` e `jan:dez`

## Valor

Um `tibble` com `ano`, `n_linhas`, `meses_sem_registro` e
`soma_internacoes`

## Exemplos

``` r
gerar_conferencia()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 3 × 4
#>     ano n_linhas meses_sem_registro soma_internacoes
#>   <int>    <int>              <int>            <dbl>
#> 1  2023       96                  4            69844
#> 2  2024       96                  2            70591
#> 3  2025       96                  3            67460
```

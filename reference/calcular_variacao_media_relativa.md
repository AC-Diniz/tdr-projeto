# Variacao percentual da media relativa entre dois anos

Variacao percentual da media relativa entre dois anos

## Uso

``` r
calcular_variacao_media_relativa(
  tabela_completa = processar_internacoes(),
  ano_inicial = 2023,
  ano_final = 2025
)
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

- ano_inicial:

  Ano inicial

- ano_final:

  Ano final

## Valor

Valor numerico da variacao percentual

## Exemplos

``` r
calcular_variacao_media_relativa(ano_inicial = 2023, ano_final = 2025)
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> [1] -4.183767
```

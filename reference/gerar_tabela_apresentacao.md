# Tabela ampla por categoria e ano

Tabela ampla por categoria e ano

## Uso

``` r
gerar_tabela_apresentacao(tabela_completa = processar_internacoes())
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

## Valor

Um `tibble` com totais anuais por `natureza`

## Exemplos

``` r
gerar_tabela_apresentacao()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 3 × 4
#>   natureza     `2023` `2024` `2025`
#>   <chr>         <dbl>  <dbl>  <dbl>
#> 1 Filantrópico  27102  28296  26895
#> 2 Privado       26379  26359  26144
#> 3 Público       16363  15936  14421
```

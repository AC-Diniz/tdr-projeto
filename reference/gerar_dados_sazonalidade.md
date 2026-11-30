# Media mensal por ano para analise de sazonalidade

Media mensal por ano para analise de sazonalidade

## Uso

``` r
gerar_dados_sazonalidade(tabela_completa = processar_internacoes())
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

## Valor

Um `tibble` com `ano`, `mes` e `media_mensal`

## Exemplos

``` r
gerar_dados_sazonalidade()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 36 × 3
#>      ano mes   media_mensal
#>    <int> <fct>        <dbl>
#>  1  2023 jan           3.64
#>  2  2023 fev           3.65
#>  3  2023 mar           3.78
#>  4  2023 abr           3.81
#>  5  2023 mai           3.86
#>  6  2023 jun           4.28
#>  7  2023 jul           4.53
#>  8  2023 ago           3.57
#>  9  2023 set           3.94
#> 10  2023 out           3.97
#> # ℹ 26 more rows
```

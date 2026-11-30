# Resumo anual por categoria para um ano especifico

Resumo anual por categoria para um ano especifico

## Uso

``` r
gerar_resumo_ano_categoria(
  tabela_completa = processar_internacoes(),
  ano_alvo = 2023
)
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

- ano_alvo:

  Ano inteiro a filtrar (por padrao, `2023`)

## Valor

Um `tibble` resumido por `natureza`

## Exemplos

``` r
gerar_resumo_ano_categoria(ano_alvo = 2023)
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 3 × 4
#>   natureza     unidades total_internacoes media_relativa
#>   <chr>           <int>             <dbl>          <dbl>
#> 1 Filantrópico        3             27102           3.37
#> 2 Privado             3             26379           3.58
#> 3 Público             2             16363           4.67
```

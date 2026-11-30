# Resumo por categoria de natureza juridica

Resumo por categoria de natureza juridica

## Uso

``` r
gerar_resumo_categoria(resumo_unidade = gerar_resumo_unidade())
```

## Argumentos

- resumo_unidade:

  Tabela retornada por
  [`gerar_resumo_unidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_unidade.md)

## Valor

Um `tibble` resumido por `natureza`

## Exemplos

``` r
gerar_resumo_categoria()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 3 × 4
#>   natureza     n_unidades total_ano media_relativa
#>   <chr>             <int>     <dbl>          <dbl>
#> 1 Filantrópico          3     82293           3.43
#> 2 Privado               3     78882           3.54
#> 3 Público               2     46720           4.46
```

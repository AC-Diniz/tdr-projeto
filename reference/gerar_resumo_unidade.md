# Resumo por unidade hospitalar

Resumo por unidade hospitalar

## Uso

``` r
gerar_resumo_unidade(tabela_completa = processar_internacoes())
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

## Valor

Um `tibble` resumido por unidade.

## Exemplos

``` r
gerar_resumo_unidade()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 8 × 6
#>   codigo nome                   natureza meses_registro total_ano media_relativa
#>   <chr>  <chr>                  <chr>             <int>     <dbl>          <dbl>
#> 1 HO09   Hospital de Campo Mou… Público              35     26538           4.64
#> 2 HO01   Hospital de Paranavaí  Público              36     20182           4.28
#> 3 HO08   Hospital de Toledo     Privado              36     17400           4.20
#> 4 HO06   Hospital de Ivaiporã   Filantr…             32     22490           3.67
#> 5 HO03   Hospital de Lapa       Filantr…             35     35451           3.58
#> 6 HO02   Hospital de Maringá    Privado              35     30741           3.49
#> 7 HO05   Hospital de Umuarama   Filantr…             35     24352           3.05
#> 8 HO04   Hospital de Guarapuava Privado              35     30741           2.92
```

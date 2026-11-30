# Categorias com maior e menor media relativa

Categorias com maior e menor media relativa

## Uso

``` r
gerar_extremos_categoria(resumo_categoria = gerar_resumo_categoria())
```

## Argumentos

- resumo_categoria:

  Tabela retornada por
  [`gerar_resumo_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_categoria.md)

## Valor

Lista com `cat_maior` e `cat_menor`

## Exemplos

``` r
gerar_extremos_categoria()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> $cat_maior
#> [1] "Público"
#> 
#> $cat_menor
#> [1] "Filantrópico"
#> 
```

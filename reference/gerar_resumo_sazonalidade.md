# Mes de maior e menor media relativa global

Mes de maior e menor media relativa global

## Uso

``` r
gerar_resumo_sazonalidade(tabela_completa = processar_internacoes())
```

## Argumentos

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

## Valor

Lista com `mes_maior` e `mes_menor`

## Exemplos

``` r
gerar_resumo_sazonalidade()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> $mes_maior
#> [1] "julho"
#> 
#> $mes_menor
#> [1] "dezembro"
#> 
```

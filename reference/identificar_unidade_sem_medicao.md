# Identifica as unidades do cadastro sem medicao na tabela completa

Identifica as unidades do cadastro sem medicao na tabela completa

## Uso

``` r
identificar_unidade_sem_medicao(
  cadastro = ler_cadastro(),
  tabela_completa = processar_internacoes()
)
```

## Argumentos

- cadastro:

  Tabela retornada por
  [`ler_cadastro()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_cadastro.md)

- tabela_completa:

  Tabela retornada por
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)

## Valor

Um `tibble` com unidades sem correspondencia em `tabela_completa`

## Exemplos

``` r
identificar_unidade_sem_medicao()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 1 × 4
#>   codigo nome                       natureza leitos
#>   <chr>  <chr>                      <chr>     <dbl>
#> 1 HO07   Hospital de Telêmaco Borba Público     281
```

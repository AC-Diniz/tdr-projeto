# Le o cadastro das unidades hositalares

Lê o arquivo `cadastro.csv` com o separador `;`, codificacao `latin1` e
tipos de coluna explicitados

## Uso

``` r
ler_cadastro(caminho = caminho_extdata("cadastro.csv"))
```

## Argumentos

- caminho:

  Caminho do arquivo cadastro. Por padrao, busca em
  `inst/extdata/cadastro.csv`

## Valor

Um `tibble` com `codigo`, `nome`, `natureza` e `leitos`

## Exemplos

``` r
cad <- ler_cadastro()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
head(cad)
#> # A tibble: 6 × 4
#>   codigo nome                   natureza     leitos
#>   <chr>  <chr>                  <chr>         <dbl>
#> 1 HO01   Hospital de Paranavaí  Público         131
#> 2 HO02   Hospital de Maringá    Privado         245
#> 3 HO03   Hospital de Lapa       Filantrópico    275
#> 4 HO04   Hospital de Guarapuava Privado         292
#> 5 HO05   Hospital de Umuarama   Filantrópico    222
#> 6 HO06   Hospital de Ivaiporã   Filantrópico    170
```

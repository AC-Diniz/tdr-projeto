# Le e empilha os arquivos anuais de internacoes

Le e empilha os arquivos anuais de internacoes

## Uso

``` r
empilhar_internacoes(
  arq_23 = caminho_extdata("internacoes_2023.csv"),
  arq_24 = caminho_extdata("internacoes_2024.csv"),
  arq_25 = caminho_extdata("internacoes_2025.csv")
)
```

## Argumentos

- arq_23:

  Caminho do arquivo de 2023

- arq_24:

  Caminho do arquivo de 2024

- arq_25:

  Caminho do arquivo de 2025

## Valor

Um `tibble` com `ano`, `codigo` e os meses `jan` a `dez`

## Exemplos

``` r
empilhar_internacoes()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 24 × 14
#>    codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov
#>    <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 HO01     526   569   564   511   650   591   698   622   603   569   515
#>  2 HO02     823   822   833   907   989  1184  1035   864   895   887   821
#>  3 HO03     905   954  1002   983  1097  1182   995  1131   952  1074  1025
#>  4 HO04     855   804   875   766    NA   949   918   946   889   919   821
#>  5 HO05     703   650   675   653   741   703   785   695   690   740   657
#>  6 HO06     655   621   711   742   789   773   793    NA   762   706   676
#>  7 HO08     454   464   485   526   520   522   617   511   485   475   457
#>  8 HO09     729   746   710   765   861   814  1014   856   791   809   689
#>  9 HO01     503   471   596   559   639   576   647   580   539   548   555
#> 10 HO02     769   796   867   777   924  1039  1014   791   935   893    NA
#> # ℹ 14 more rows
#> # ℹ 2 more variables: dez <dbl>, ano <int>
```

# Le um arquivo anual de internacoes

Le um arquivo anual de internacoes

## Uso

``` r
ler_internacao(caminho = caminho_extdata("internacoes_2023.csv"))
```

## Argumentos

- caminho:

  Caminho para o csv anual. Por padrao, usa o arquivo de 2023

## Valor

Um `tibble` com `codigo` e os meses de `jan` a `dez`

## Exemplos

``` r
ler_internacao()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> # A tibble: 8 × 13
#>   codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov   dez
#>   <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1 HO01     526   569   564   511   650   591   698   622   603   569   515   461
#> 2 HO02     823   822   833   907   989  1184  1035   864   895   887   821   800
#> 3 HO03     905   954  1002   983  1097  1182   995  1131   952  1074  1025   882
#> 4 HO04     855   804   875   766    NA   949   918   946   889   919   821   846
#> 5 HO05     703   650   675   653   741   703   785   695   690   740   657    NA
#> 6 HO06     655   621   711   742   789   773   793    NA   762   706   676    NA
#> 7 HO08     454   464   485   526   520   522   617   511   485   475   457   415
#> 8 HO09     729   746   710   765   861   814  1014   856   791   809   689   700
```

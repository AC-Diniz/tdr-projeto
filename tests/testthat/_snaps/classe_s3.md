# metodos S3 de internacoes_tbl funcionam e print gera snapshot

    Code
      print(internacoes)
    Output
      Resumo internacoes: 8 unidades | 3 anos | 279 meses com registro
      # A tibble: 288 x 9
         codigo   ano mes   internacoes teve_registro nome             natureza leitos
       * <chr>  <int> <fct>       <dbl> <lgl>         <chr>            <chr>     <dbl>
       1 HO01    2023 jan           526 TRUE          Hospital de Par~ Público     131
       2 HO01    2023 fev           569 TRUE          Hospital de Par~ Público     131
       3 HO01    2023 mar           564 TRUE          Hospital de Par~ Público     131
       4 HO01    2023 abr           511 TRUE          Hospital de Par~ Público     131
       5 HO01    2023 mai           650 TRUE          Hospital de Par~ Público     131
       6 HO01    2023 jun           591 TRUE          Hospital de Par~ Público     131
       7 HO01    2023 jul           698 TRUE          Hospital de Par~ Público     131
       8 HO01    2023 ago           622 TRUE          Hospital de Par~ Público     131
       9 HO01    2023 set           603 TRUE          Hospital de Par~ Público     131
      10 HO01    2023 out           569 TRUE          Hospital de Par~ Público     131
      # i 278 more rows
      # i 1 more variable: medida_relativa <dbl>


# Internacoes hospitalares mensais arrumadas (2023-2025)

Conjunto de dados arrumado com registros mensais de internacoes para
unidades hospitalares entre 2023 e 2025, com dados cadastrais e medida
relativa por leito. Os meses sem registro (`"-"`) nos arquivos originais
sao marcados com `teve_registro = FALSE` e recebem `0` em `internacoes`.

## Uso

``` r
internacoes
```

## Formato

Um objeto da classe `internacoes_tbl` (e `tbl_df`) com 9 colunas:

- codigo:

  Codigo identificador da unidade hospitalar

- ano:

  Ano de referencia (`2023`, `2024` ou `2025`)

- mes:

  Mes do ano como fator ordenado de `jan` a `dez`

- internacoes:

  Numero de internacoes registradas (0 quando sem registro)

- teve_registro:

  Indicador logico (`TRUE` quando houve registro no arquivo original)

- nome:

  Nome da unidade hospitalar

- natureza:

  Categoria juridica da unidade

- leitos:

  Numero de leitos da unidade

- medida_relativa:

  Razao entre `internacoes` e `leitos`

## Fonte

Arquivos brutos em `inst/extdata/` (`cadastro.csv`,
`internacoes_2023.csv`, `internacoes_2024.csv` e `internacoes_2025.csv`)

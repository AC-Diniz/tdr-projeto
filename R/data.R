#' Internacoes hospitalares mensais arrumadas (2023-2025)
#'
#' Conjunto de dados arrumado com registros mensais de internacoes para unidades
#' hospitalares entre 2023 e 2025, com dados cadastrais e medida relativa por leito.
#' Os meses sem registro (`"-"`) nos arquivos originais sao marcados com `teve_registro = FALSE`
#' e recebem `0` em `internacoes`.
#'
#' @format Um objeto da classe `internacoes_tbl` (e `tbl_df`) com 9 colunas:
#' \describe{
#'   \item{codigo}{Codigo identificador da unidade hospitalar}
#'   \item{ano}{Ano de referencia (`2023`, `2024` ou `2025`)}
#'   \item{mes}{Mes do ano como fator ordenado de `jan` a `dez`}
#'   \item{internacoes}{Numero de internacoes registradas (0 quando sem registro)}
#'   \item{teve_registro}{Indicador logico (`TRUE` quando houve registro no arquivo original)}
#'   \item{nome}{Nome da unidade hospitalar}
#'   \item{natureza}{Categoria juridica da unidade}
#'   \item{leitos}{Numero de leitos da unidade}
#'   \item{medida_relativa}{Razao entre `internacoes` e `leitos`}
#' }
#'
#' @source Arquivos brutos em `inst/extdata/` (`cadastro.csv`, `internacoes_2023.csv`, `internacoes_2024.csv` e `internacoes_2025.csv`)
"internacoes"

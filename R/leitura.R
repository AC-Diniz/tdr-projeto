#' Le o cadastro das unidades hositalares
#'
#' Lê o arquivo `cadastro.csv` com o separador `;`, codificacao `latin1` e
#' tipos de coluna explicitados
#'
#' @param caminho Caminho do arquivo cadastro. Por padrao, busca em `inst/extdata/cadastro.csv`
#'
#' @returns Um `tibble` com `codigo`, `nome`, `natureza` e `leitos`
#' @export
#'
#' @examples
#' cad <- ler_cadastro()
#' head(cad)

ler_cadastro <- function(caminho = caminho_extdata("cadastro.csv")) {
  if (!is.character(caminho) || length(caminho) != 1L || is.na(caminho) || !file.exists(caminho)) {
    rlang::abort(
      message = paste0("Arquivo de cadastro nao encontrado: ", caminho),
      class = "internacoes_erro_arquivo_inexistente"
    )
  }

  tab <- readr::read_csv2(
    file = caminho,
    locale = readr::locale(encoding = "ISO-8859-1"),
    col_types = readr::cols(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      natureza = readr::col_character(),
      leitos = readr::col_double()
    ),
    na = c("", "NA", "N/A", "-"),
    show_col_types = FALSE
  )

  esperadas <- c("codigo", "nome", "natureza", "leitos")
  faltantes <- setdiff(esperadas, names(tab))
  if (length(faltantes) > 0L) {
    rlang::abort(
      message = paste0(
        "Colunas ausentes no cadastro: ",
        paste(faltantes, collapse = ", ")
      ),
      class = "internacoes_erro_colunas_ausentes"
    )
  }

  tab

}


#' Le um arquivo anual de internacoes
#'
#' @param caminho Caminho para o csv anual. Por padrao, usa o arquivo de 2023
#'
#' @returns Um `tibble` com `codigo` e os meses de `jan` a `dez`
#' @export
#'
#' @examples
#' ler_internacao()

ler_internacao <- function(caminho = caminho_extdata("internacoes_2023.csv")) {
  if (!is.character(caminho) || length(caminho) != 1L || is.na(caminho) || !file.exists(caminho)) {
    rlang::abort(
      message = paste0("Arquivo de internacoes nao encontrado: ", caminho),
      class = "internacoes_erro_arquivo_inexistente"
    )
  }

  tab <- readr::read_csv2(
    file = caminho,
    locale = readr::locale(encoding = "ISO-8859-1", decimal_mark = "."),
    col_types = readr::cols(
      codigo = readr::col_character(),
      .default = readr::col_double()
    ),
    na = c("", "NA", "-", "NAO_INFORMADO", "NAO-INFORMADO"),
    show_col_types = FALSE
  )

  meses <- c("jan", "fev", "mar", "abr", "mai", "jun", "jul", "ago", "set", "out", "nov", "dez")
  faltantes <- setdiff(c("codigo", meses), names(tab))
  if (length(faltantes) > 0L) {
    rlang::abort(
      message = paste0("Colunas ausentes em ", caminho, ": ", paste(faltantes, collapse = ", ")),
      class = "internacoes_erro_colunas_ausentes"
    )
  }

  tab
}

#' Le e empilha os arquivos anuais de internacoes
#'
#' @param arq_23 Caminho do arquivo de 2023
#' @param arq_24 Caminho do arquivo de 2024
#' @param arq_25 Caminho do arquivo de 2025
#'
#' @returns Um `tibble` com `ano`, `codigo` e os meses `jan` a `dez`
#' @export
#'
#' @examples
#' empilhar_internacoes()

empilhar_internacoes <- function(
    arq_23 = caminho_extdata("internacoes_2023.csv"),
    arq_24 = caminho_extdata("internacoes_2024.csv"),
    arq_25 = caminho_extdata("internacoes_2025.csv")
) {
  caminhos <- c(arq_23, arq_24, arq_25)
  names(caminhos) <- caminhos

  caminhos |>
   purrr::map(~ ler_internacao(.x)) |>
    purrr::list_rbind(names_to = "origem") |>
    dplyr::mutate(ano = as.integer(stringr::str_extract(basename(.data$origem), "(2023|2024|2025)"))) |>
    dplyr::select(-"origem")
}

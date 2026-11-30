#' Arruma os dados de internacoes e junta ao cadastro
#'
#' @param dados_internacoes Tabela retornada por [empilhar_internacoes()]
#' @param cadastro Tabela retornada por [ler_cadastro()]
#'
#' @returns Um `tibble` arrumado com `ano`, `codigo`, `mes`, `internacoes`, `teve_registro`, `nome`, `natureza`, `leitos` e `medida_relativa`
#' @export
#'
#' @importFrom rlang .data .env
#'
#' @examples
#' tab <- processar_internacoes()
#' nrow(tab)

processar_internacoes <- function(
    dados_internacoes = empilhar_internacoes(),
    cadastro = ler_cadastro()
) {
  meses_nivel <- c(
    "jan", "fev", "mar", "abr", "mai", "jun", "jul",
    "ago", "set", "out", "nov", "dez"
  )

  falt_cad <- setdiff(c("codigo", "nome", "natureza", "leitos"), names(cadastro))
  if (length(falt_cad) > 0L) {
    rlang::abort(
      message = paste0("`cadastro` sem colunas esperadas: ", paste(falt_cad, collapse = ", ")),
      class = "internacoes_erro_colunas_ausentes"
    )
  }

  res <- dados_internacoes |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses_nivel),
      names_to = "mes",
      values_to = "internacoes"
    ) |>
    dplyr::mutate(
      mes = factor(.data$mes, levels = meses_nivel),
      teve_registro = !is.na(.data$internacoes),
      internacoes = tidyr::replace_na(.data$internacoes, 0)
    ) |>
    dplyr::left_join(cadastro, by = "codigo", relationship = "many-to-one") |>
    dplyr::mutate(medida_relativa = .data$internacoes / .data$leitos)

  new_internacoes_tbl(res)

  dados_internacoes |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses_nivel),
      names_to = "mes",
      values_to = "internacoes"
    ) |>
    dplyr::mutate(
      mes = factor(.data$mes, levels = meses_nivel),
      teve_registro = !is.na(.data$internacoes),
      internacoes = tidyr::replace_na(.data$internacoes, 0)
    ) |>
    dplyr::left_join(cadastro, by = "codigo", relationship = "many-to-one") |>
    dplyr::mutate(medida_relativa = .data$internacoes / .data$leitos)
}

#' Confere linhas, valores ausentes e soma por ano
#'
#' @param dados_internacoes Tabela ampla empilhada com coluna `ano` e `jan:dez`
#'
#' @returns Um `tibble` com `ano`, `n_linhas`, `meses_sem_registro` e `soma_internacoes`
#' @export
#'
#' @examples
#' gerar_conferencia()

gerar_conferencia <- function(dados_internacoes = empilhar_internacoes()) {
  meses <- c("jan", "fev", "mar", "abr", "mai", "jun", "jul", "ago", "set", "out", "nov", "dez")

  dados_internacoes |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses),
      names_to = "mes",
      values_to = "internacoes"
    ) |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      n_linhas = dplyr::n(),
      meses_sem_registro = sum(is.na(.data$internacoes)),
      soma_internacoes = sum(.data$internacoes, na.rm = TRUE),
      .groups = "drop"
    )
}

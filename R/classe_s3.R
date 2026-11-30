new_internacoes_tbl <- function(x) {
  structure(
    x,
    class = unique(c("internacoes_tbl", class(x)))
  )
}

#' Imprime o objeto da classe internacoes_tbl
#'
#' Exibe uma linha de resumo com o numero de unidades, anos e meses com registro e dlega a imoressao tabular para o metodo seguinte (`NextMethod()`)
#'
#' @param x Objeto da classe `internacoes_tbl`
#' @param ... Argumentos adicionais repassados a `NextMethod()`
#'
#' @returns O proprio objeto `x`
#' @export

print.internacoes_tbl <- function(x, ...) {
  n_unidades <- dplyr::n_distinct(x$codigo)
  n_anos <- dplyr::n_distinct(x$ano)
  n_meses_reg <- if ("teve_registro" %in% names(x)) {
    sum(x$teve_registro, na.rm = TRUE)
  } else {
    sum(!is.na(x$internacoes))
  }

  cat(
    sprintf(
      "Resumo internacoes: %d unidades | %d anos | %d meses com registro\n",
      n_unidades,
      n_anos,
      n_meses_reg
    )
  )

  NextMethod()
}

#' Sumariza o objeto internacoes_tbl por ano
#'
#' Devolve a conferencia por ano com numero de linhas, meses sem registro e
#' soma das internacoes registradas
#'
#' @param object Objeto da classe `internacoes_tbl`
#' @param ... Argumentos adicionais (nao utilizados)
#'
#' @returns Um `tibble` com `ano`, `n_linhas`, `meses_sem_registro` e `soma_internacoes`
#' @export

summary.internacoes_tbl <- function(object, ...) {
  sem_reg <- if ("teve_registro" %in% names(object)) {
    sum(!object$teve_registro, na.rm = TRUE)
  } else {
    sum(is.na(object$internacoes))
  }

  object |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      n_linhas = dplyr::n(),
      meses_sem_registro = sum(
        if ("teve_registro" %in% names(dplyr::cur_data())) {
          !.data$teve_registro
        } else {
          is.na(.data$internacoes)
        },
        na.rm = TRUE
      ),
      soma_internacoes = sum(.data$internacoes, na.rm = TRUE),
      .groups = "drop"
    )
}

#' Desenha a sazonalidade de internacoes_tbl
#'
#' Gera um grafico da media mensal da medida relativa por ano ao longo dos meses do calendario
#'
#' @param x Objeto da classe `internacoes_tbl`
#' @param ... Argumentos adicionais repassados a [ggplot2::ggplot()]
#'
#' @returns Um objeto `ggplot`
#' @export

plot.internacoes_tbl <- function(x, ...) {
  dados_saz <- gerar_dados_sazonalidade(x)

  ggplot2::ggplot(
    dados_saz,
    ggplot2::aes(
      x = .data$mes,
      y = .data$media_mensal,
      group = factor(.data$ano),
      color = factor(.data$ano)
    ),
    ...
  ) +
    ggplot2::geom_line(linewidth = 0.8) +
    ggplot2::geom_point(size = 2) +
    ggplot2::labs(
      x = "Mes",
      y = "Media relativa (internacoes / leitos)",
      color = "Ano",
      title = "Sazonalidade mensal das internacoes por ano"
    ) +
    ggplot2::theme_minimal()
}

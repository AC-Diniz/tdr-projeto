#' Resumo por unidade hospitalar
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#'
#' @returns Um `tibble` resumido por unidade.
#' @export
#'
#' @examples
#' gerar_resumo_unidade()

gerar_resumo_unidade <- function(tabela_completa = processar_internacoes()) {
  tabela_completa |>
    dplyr::group_by(.data$codigo, .data$nome, .data$natureza) |>
    dplyr::summarise(
      meses_registro = sum(.data$teve_registro),
      total_ano = sum(.data$internacoes),
      media_relativa = mean(.data$medida_relativa),
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(.data$media_relativa))
}

#' Resumo por categoria de natureza juridica
#'
#' @param resumo_unidade Tabela retornada por [gerar_resumo_unidade()]
#'
#' @returns Um `tibble` resumido por `natureza`
#' @export
#'
#' @examples
#' gerar_resumo_categoria()

gerar_resumo_categoria <- function(resumo_unidade = gerar_resumo_unidade()) {
  resumo_unidade |>
    dplyr::group_by(.data$natureza) |>
    dplyr::summarise(
      n_unidades = dplyr::n(),
      total_ano = sum(.data$total_ano),
      media_relativa = mean(.data$media_relativa),
      .groups = "drop"
    )
}

#' Tabela ampla por categoria e ano
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#'
#' @returns Um `tibble` com totais anuais por `natureza`
#' @export
#'
#' @examples
#' gerar_tabela_apresentacao()

gerar_tabela_apresentacao <- function(tabela_completa = processar_internacoes()) {
  tabela_completa |>
    dplyr::group_by(.data$natureza, .data$ano) |>
    dplyr::summarise(total_anual = sum(.data$internacoes), .groups = "drop") |>
    tidyr::pivot_wider(
      names_from = "ano",
      values_from = "total_anual"
    )
}

#' Identifica as unidades do cadastro sem medicao na tabela completa
#'
#' @param cadastro Tabela retornada por [ler_cadastro()]
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#'
#' @returns Um `tibble` com unidades sem correspondencia em `tabela_completa`
#' @export
#'
#' @examples
#' identificar_unidade_sem_medicao()

identificar_unidade_sem_medicao <- function(
    cadastro = ler_cadastro(),
    tabela_completa = processar_internacoes()
) {
  dplyr::anti_join(cadastro, tabela_completa, by = "codigo")
}

#' Media mensal por ano para analise de sazonalidade
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#'
#' @returns Um `tibble` com `ano`, `mes` e `media_mensal`
#' @export
#'
#' @examples
#' gerar_dados_sazonalidade()

gerar_dados_sazonalidade <- function(tabela_completa = processar_internacoes()) {
  tabela_completa |>
    dplyr::group_by(.data$ano, .data$mes) |>
    dplyr::summarise(
      media_mensal = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    )
}

#' Mes de maior e menor media relativa global
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#'
#' @returns Lista com `mes_maior` e `mes_menor`
#' @export
#'
#' @examples
#' gerar_resumo_sazonalidade()

gerar_resumo_sazonalidade <- function(tabela_completa = processar_internacoes()) {
  nomes_meses <- c(
    jan = "janeiro", fev = "fevereiro", mar = "marco", abr = "abril",
    mai = "maio", jun = "junho", jul = "julho", ago = "agosto",
    set = "setembro", out = "outubro", nov = "novembro", dez = "dezembro"
  )

  resumo_mes <- tabela_completa |>
    dplyr::group_by(.data$mes) |>
    dplyr::summarise(
      media = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    )

  mes_maior_cod <- resumo_mes |>
    dplyr::filter(.data$media == max(.data$media)) |>
    dplyr::pull(.data$mes) |>
    as.character()

  mes_menor_cod <- resumo_mes |>
    dplyr::filter(.data$media == min(.data$media)) |>
    dplyr::pull(.data$mes) |>
    as.character()

  list(
    mes_maior = unname(nomes_meses[mes_maior_cod]),
    mes_menor = unname(nomes_meses[mes_menor_cod])
  )
}

#' Resumo anual por categoria para um ano especifico
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#' @param ano_alvo Ano inteiro a filtrar (por padrao, `2023`)
#'
#' @returns Um `tibble` resumido por `natureza`
#' @export
#'
#' @examples
#' gerar_resumo_ano_categoria(ano_alvo = 2023)

gerar_resumo_ano_categoria <- function(tabela_completa = processar_internacoes(), ano_alvo = 2023) {
  tabela_completa |>
    dplyr::filter(.data$ano == .env$ano_alvo) |>
    dplyr::group_by(.data$natureza) |>
    dplyr::summarise(
      unidades = dplyr::n_distinct(.data$codigo),
      total_internacoes = sum(.data$internacoes, na.rm = TRUE),
      media_relativa = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    )
}

#' Variacao percentual da media relativa entre dois anos
#'
#' @param tabela_completa Tabela retornada por [processar_internacoes()]
#' @param ano_inicial Ano inicial
#' @param ano_final Ano final
#'
#' @returns Valor numerico da variacao percentual
#' @export
#'
#' @examples
#' calcular_variacao_media_relativa(ano_inicial = 2023, ano_final = 2025)

calcular_variacao_media_relativa <- function(
    tabela_completa = processar_internacoes(),
    ano_inicial = 2023,
    ano_final = 2025
) {
  media_inicial <- tabela_completa |>
    dplyr::filter(.data$ano == .env$ano_inicial) |>
    dplyr::summarise(m = mean(.data$medida_relativa, na.rm = TRUE)) |>
    dplyr::pull(.data$m)

  media_final <- tabela_completa |>
    dplyr::filter(.data$ano == .env$ano_final) |>
    dplyr::summarise(m = mean(.data$medida_relativa, na.rm = TRUE)) |>
    dplyr::pull(.data$m)

  ((media_final - media_inicial) / media_inicial) * 100
}

#' Categorias com maior e menor media relativa
#'
#' @param resumo_categoria Tabela retornada por [gerar_resumo_categoria()]
#'
#' @returns Lista com `cat_maior` e `cat_menor`
#' @export
#'
#' @examples
#' gerar_extremos_categoria()

gerar_extremos_categoria <- function(resumo_categoria = gerar_resumo_categoria()) {
  cat_maior <- resumo_categoria |>
    dplyr::filter(.data$media_relativa == max(.data$media_relativa)) |>
    dplyr::pull(.data$natureza)

  cat_menor <- resumo_categoria |>
    dplyr::filter(.data$media_relativa == min(.data$media_relativa)) |>
    dplyr::pull(.data$natureza)

  list(
    cat_maior = cat_maior,
    cat_menor = cat_menor
  )
}

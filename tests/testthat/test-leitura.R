test_that("ler_cadastro e empilhar_internacoes leem os dados e conferem com LEIA-ME.txt", {
  cad <- ler_cadastro()
  emp <- empilhar_internacoes()

  expect_s3_class(cad, "tbl_df")
  expect_equal(nrow(cad), 9L)
  expect_true(all(c("codigo", "nome", "natureza", "leitos") %in% names(cad)))

  expect_s3_class(emp, "tbl_df")
  expect_true(all(c("ano", "codigo", "jan", "dez") %in% names(emp)))

  meses <- c("jan", "fev", "mar", "abr", "mai", "jun", "jul", "ago", "set", "out", "nov", "dez")
  ausentes_por_ano <- emp |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses),
      names_to = "mes",
      values_to = "valor"
    ) |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      n_ausentes = sum(is.na(.data$valor)),
      .groups = "drop"
    )

  anos_vec <- as.integer(as.character(ausentes_por_ano$ano))
  n_2023 <- ausentes_por_ano$n_ausentes[which(anos_vec == 2023L)]
  n_2024 <- ausentes_por_ano$n_ausentes[which(anos_vec == 2024L)]
  n_2025 <- ausentes_por_ano$n_ausentes[which(anos_vec == 2025L)]

  expect_equal(sum(ausentes_por_ano$n_ausentes), 9L)
  expect_equal(n_2023, 4L)
  expect_equal(n_2024, 2L)
  expect_equal(n_2025, 3L)
})

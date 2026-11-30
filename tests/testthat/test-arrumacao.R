test_that("processar_internacoes trata meses sem registro e cria medida_relativa", {
  tab <- processar_internacoes()

  expect_s3_class(tab, "internacoes_tbl")
  expect_true(all(c("teve_registro", "medida_relativa") %in% names(tab)))
  expect_false(anyNA(tab$internacoes))
  expect_true(any(!tab$teve_registro))
  expect_true(all(tab$internacoes[!tab$teve_registro] == 0))
})

test_that("gerar_conferencia e identificar_unidade_sem_medicao conferem com LEIA-ME.txt", {
  conf <- gerar_conferencia()
  sem_med <- identificar_unidade_sem_medicao()

  expect_s3_class(conf, "tbl_df")
  expect_equal(sum(conf$meses_sem_registro), 9L)
  expect_equal(nrow(sem_med), 1L)
  expect_equal(sem_med$codigo, "HO07")
})

test_that("processar_internacoes dispara erro de classe propria quando faltam colunas", {
  expect_error(
    processar_internacoes(cadastro = data.frame(codigo = "HO01")),
    class = "internacoes_erro_colunas_ausentes"
  )
})

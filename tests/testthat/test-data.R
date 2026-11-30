test_that("dataset internacoes esta valido e consistente com processar_internacoes()", {
  expect_s3_class(internacoes, "internacoes_tbl")
  expect_named(
    internacoes,
    c(
      "codigo", "ano", "mes", "internacoes",
      "teve_registro", "nome", "natureza", "leitos", "medida_relativa"
    )
  )
  expect_s3_class(internacoes$mes, "factor")
  expect_type(internacoes$teve_registro, "logical")
  expect_false(anyNA(internacoes$internacoes))
  expect_equal(internacoes, processar_internacoes())
})

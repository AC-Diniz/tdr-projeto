test_that("metodos S3 de internacoes_tbl funcionam e print gera snapshot", {
  expect_s3_class(internacoes, "internacoes_tbl")
  expect_s3_class(summary(internacoes), "tbl_df")
  expect_s3_class(plot(internacoes), "ggplot")
  expect_snapshot(print(internacoes))
})

test_that("caminho_extdata retorna o caminho existente para arquivos de inst/extdata", {
  caminho_cad <- caminho_extdata("cadastro.csv")
  expect_true(file.exists(caminho_cad))
  expect_match(basename(caminho_cad), "^cadastro.csv$")
})

test_that("caminho_extdata dispara erro para arquivo inexistente", {
  expect_error(
    caminho_extdata("arquivo_inexistente.csv")
  )
})

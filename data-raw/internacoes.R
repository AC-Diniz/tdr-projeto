## code to prepare `internacoes` dataset goes here

internacoes <- processar_internacoes(
  dados_internacoes = empilhar_internacoes(),
  cadastro = ler_cadastro()
)

usethis::use_data(internacoes, overwrite = TRUE)

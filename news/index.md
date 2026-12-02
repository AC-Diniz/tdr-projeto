# Changelog

## internacoes 0.1.0

- Primeira versão do pacote `internacoes`, com os dados brutos em
  `inst/extdata/` (`cadastro.csv`, `internacoes_2023.csv`,
  `internacoes_2024.csv`, `internacoes_2025.csv` e `LEIA-ME.txt`) e o
  conjunto de dados `internacoes` (2023–2025).
- Leitura e arrumação de dados:
  [`caminho_extdata()`](https://AC-Diniz.github.io/tdr-projeto/reference/caminho_extdata.md),
  [`ler_cadastro()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_cadastro.md),
  [`ler_internacao()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_internacao.md),
  [`empilhar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/empilhar_internacoes.md),
  [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md),
  [`gerar_conferencia()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_conferencia.md)
  e
  [`identificar_unidade_sem_medicao()`](https://AC-Diniz.github.io/tdr-projeto/reference/identificar_unidade_sem_medicao.md).
- Classe S3 `internacoes_tbl` com métodos
  [`print.internacoes_tbl()`](https://AC-Diniz.github.io/tdr-projeto/reference/print.internacoes_tbl.md),
  [`summary.internacoes_tbl()`](https://AC-Diniz.github.io/tdr-projeto/reference/summary.internacoes_tbl.md)
  e
  [`plot.internacoes_tbl()`](https://AC-Diniz.github.io/tdr-projeto/reference/plot.internacoes_tbl.md).
- Resumos e indicadores:
  [`gerar_resumo_unidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_unidade.md),
  [`gerar_resumo_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_categoria.md),
  [`gerar_tabela_apresentacao()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_tabela_apresentacao.md),
  [`gerar_dados_sazonalidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_dados_sazonalidade.md),
  [`gerar_resumo_sazonalidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_sazonalidade.md),
  [`gerar_resumo_ano_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_ano_categoria.md),
  [`calcular_variacao_media_relativa()`](https://AC-Diniz.github.io/tdr-projeto/reference/calcular_variacao_media_relativa.md)
  e
  [`gerar_extremos_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_extremos_categoria.md).
- Testes automatizados com `testthat`, vinheta em Quarto, integração
  contínua com GitHub Actions (`R-CMD-check` e `pkgdown`) e site de
  documentação em português.

# internacoes 0.1.0

* Primeira versão do pacote `internacoes`, com os dados brutos em `inst/extdata/` (`cadastro.csv`, `internacoes_2023.csv`, `internacoes_2024.csv`, `internacoes_2025.csv` e `LEIA-ME.txt`) e o conjunto de dados `internacoes` (2023–2025).
* Leitura e arrumação de dados: `caminho_extdata()`, `ler_cadastro()`, `ler_internacao()`, `empilhar_internacoes()`, `processar_internacoes()`, `gerar_conferencia()` e `identificar_unidade_sem_medicao()`.
* Classe S3 `internacoes_tbl` com métodos `print.internacoes_tbl()`, `summary.internacoes_tbl()` e `plot.internacoes_tbl()`.
* Resumos e indicadores: `gerar_resumo_unidade()`, `gerar_resumo_categoria()`, `gerar_tabela_apresentacao()`, `gerar_dados_sazonalidade()`, `gerar_resumo_sazonalidade()`, `gerar_resumo_ano_categoria()`, `calcular_variacao_media_relativa()` e `gerar_extremos_categoria()`.
* Testes automatizados com `testthat`, vinheta em Quarto, integração contínua com GitHub Actions (`R-CMD-check` e `pkgdown`) e site de documentação em português.

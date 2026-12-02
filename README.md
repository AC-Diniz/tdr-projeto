
# internacoes

<!-- badges: start -->
[![R-CMD-check](https://github.com/AC-Diniz/tdr-projeto/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/AC-Diniz/tdr-projeto/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/AC-Diniz/tdr-projeto/actions/workflows/pkgdown.yaml/badge.svg)](https://github.com/AC-Diniz/tdr-projeto/actions/workflows/pkgdown.yaml)
<!-- badges: end -->

O pacote `internacoes` lê, valida, organiza em formato *tidy* e calcula resumos descritivos sobre internações hospitalares mensais (2023 a 2025) e informações cadastrais de unidades de saúde (código, nome, natureza e leitos). Os arquivos brutos incluídos em `inst/extdata/` (`cadastro.csv`, `internacoes_2023.csv`, `internacoes_2024.csv`, `internacoes_2025.csv` e `LEIA-ME.txt`) vêm do material da disciplina, selecionados por sorteio.

## Installation

Você pode instalar a versão `0.1.0` internacoes a partir do [GitHub](https://github.com/) com o pacote `pak`:

``` r
# install.packages("pak")
pak::pak("AC-Diniz/tdr-projeto@v0.1.0")
```

## Examplo

Esse é um exemplo rápido de um comando para carregar e acessar algumas informações do pacote

``` r
library(internacoes)
data("internacoes")
internacoes

summary(internacoes)
gerar_resumo_categoria(internacoes)
```

## Qualidade, testes e verificação
**R CMD check:** executado localmente por meio do `devtools::check()`e continuamente via GitHub Actions nas cinco configurações
do workflow `check-standard`, encerrando sem erros e sem avisos.

**Cobertura de testes:** validada com `covr::package_coverage()`, alcançando `90.23256` de cobertura no pacote.

## Declaração do uso de LLMs
O modelo Gemini foi utilizado para apoio ao longo do desenvolvimento do pacote:
  * Partes em que foi utilizado: estruturação inicial das funções e métodos S3, apoio na escrita dos testes com `testthat`,
  diagnóstico de falhas e `NOTEs` durante `devtools::test()` e `devtools:check()`, e configuração dos arquivos .yaml e .md.
  
  * Como o resultado foi conferido em cada trecho:
  Cada trecho foi executado e revisado no rStudio, comparando com os valores de referência do `LEIA-ME.txt` nos testes automatizados,
  validado por `devtools::check()` e `pkgdown::check_pkgdown()`, e verificado nas execuções do GitHub Actions e no site publicado

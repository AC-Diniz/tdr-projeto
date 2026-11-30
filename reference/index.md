# Índice de pacotes

## Dados e arquivos brutos

- [`internacoes`](https://AC-Diniz.github.io/tdr-projeto/reference/internacoes.md)
  : Internacoes hospitalares mensais arrumadas (2023-2025)

- [`caminho_extdata()`](https://AC-Diniz.github.io/tdr-projeto/reference/caminho_extdata.md)
  :

  Localiza o arquivo de dados brutos do pacote Retorna o caminho de um
  arquivo em `inst/extdata/` por meio de system.file

## Leitura e arrumação

- [`ler_cadastro()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_cadastro.md)
  : Le o cadastro das unidades hositalares
- [`ler_internacao()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_internacao.md)
  : Le um arquivo anual de internacoes
- [`empilhar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/empilhar_internacoes.md)
  : Le e empilha os arquivos anuais de internacoes
- [`processar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/processar_internacoes.md)
  : Arruma os dados de internacoes e junta ao cadastro
- [`gerar_conferencia()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_conferencia.md)
  : Confere linhas, valores ausentes e soma por ano
- [`identificar_unidade_sem_medicao()`](https://AC-Diniz.github.io/tdr-projeto/reference/identificar_unidade_sem_medicao.md)
  : Identifica as unidades do cadastro sem medicao na tabela completa

## Classe S3 e métodos

- [`print(`*`<internacoes_tbl>`*`)`](https://AC-Diniz.github.io/tdr-projeto/reference/print.internacoes_tbl.md)
  : Imprime o objeto da classe internacoes_tbl
- [`summary(`*`<internacoes_tbl>`*`)`](https://AC-Diniz.github.io/tdr-projeto/reference/summary.internacoes_tbl.md)
  : Sumariza o objeto internacoes_tbl por ano
- [`plot(`*`<internacoes_tbl>`*`)`](https://AC-Diniz.github.io/tdr-projeto/reference/plot.internacoes_tbl.md)
  : Desenha a sazonalidade de internacoes_tbl

## Resumos e indicadores

- [`gerar_resumo_unidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_unidade.md)
  : Resumo por unidade hospitalar
- [`gerar_resumo_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_categoria.md)
  : Resumo por categoria de natureza juridica
- [`gerar_tabela_apresentacao()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_tabela_apresentacao.md)
  : Tabela ampla por categoria e ano
- [`gerar_dados_sazonalidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_dados_sazonalidade.md)
  : Media mensal por ano para analise de sazonalidade
- [`gerar_resumo_sazonalidade()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_sazonalidade.md)
  : Mes de maior e menor media relativa global
- [`gerar_resumo_ano_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_resumo_ano_categoria.md)
  : Resumo anual por categoria para um ano especifico
- [`calcular_variacao_media_relativa()`](https://AC-Diniz.github.io/tdr-projeto/reference/calcular_variacao_media_relativa.md)
  : Variacao percentual da media relativa entre dois anos
- [`gerar_extremos_categoria()`](https://AC-Diniz.github.io/tdr-projeto/reference/gerar_extremos_categoria.md)
  : Categorias com maior e menor media relativa

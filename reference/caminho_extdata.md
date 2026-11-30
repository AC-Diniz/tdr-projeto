# Localiza o arquivo de dados brutos do pacote Retorna o caminho de um arquivo em `inst/extdata/` por meio de system.file

Localiza o arquivo de dados brutos do pacote Retorna o caminho de um
arquivo em `inst/extdata/` por meio de system.file

## Uso

``` r
caminho_extdata(arquivo)
```

## Argumentos

- arquivo:

  Adiciona o nome do arquivo (por exemplo, `"cadastro.csv"`)

## Valor

Caminho do arquivo como string.

## Exemplos

``` r
caminho_extdata("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/internacoes/extdata/cadastro.csv"
```

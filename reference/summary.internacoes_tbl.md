# Sumariza o objeto internacoes_tbl por ano

Devolve a conferencia por ano com numero de linhas, meses sem registro e
soma das internacoes registradas

## Uso

``` r
# método S3 para a classe 'internacoes_tbl'
summary(object, ...)
```

## Argumentos

- object:

  Objeto da classe `internacoes_tbl`

- ...:

  Argumentos adicionais (nao utilizados)

## Valor

Um `tibble` com `ano`, `n_linhas`, `meses_sem_registro` e
`soma_internacoes`

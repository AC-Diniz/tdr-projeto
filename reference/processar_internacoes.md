# Arruma os dados de internacoes e junta ao cadastro

Arruma os dados de internacoes e junta ao cadastro

## Uso

``` r
processar_internacoes(
  dados_internacoes = empilhar_internacoes(),
  cadastro = ler_cadastro()
)
```

## Argumentos

- dados_internacoes:

  Tabela retornada por
  [`empilhar_internacoes()`](https://AC-Diniz.github.io/tdr-projeto/reference/empilhar_internacoes.md)

- cadastro:

  Tabela retornada por
  [`ler_cadastro()`](https://AC-Diniz.github.io/tdr-projeto/reference/ler_cadastro.md)

## Valor

Um `tibble` arrumado com `ano`, `codigo`, `mes`, `internacoes`,
`teve_registro`, `nome`, `natureza`, `leitos` e `medida_relativa`

## Exemplos

``` r
tab <- processar_internacoes()
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
#> ℹ Using "','" as decimal and "'.'" as grouping mark. Use `read_delim()` for more control.
nrow(tab)
#> [1] 288
```

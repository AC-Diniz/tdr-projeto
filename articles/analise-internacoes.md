# Internações nos hospitais de uma região de saúde Unidade de observação: hospital

## Dados

Os dados utilizados para essa análise são referentes a internações
hospitalares de uma determinada região de saúde específica. O cadastro
de unidades é composto por 9 hospitais distribuidos entre as naturezas
pública, filantrópica e privada. Os dados são simulados, sorteados para
login pessoal para a realização do trabalho.

A unidade sem medição identificada no cadastro corresponde ao hospital
Hospital de Telêmaco Borba (HO07), que não registrou atividade no
período avaliado. A [Tabela 1](#tbl-conferencia) faz a validação da
integridade dos dados em comparação com o documento `LEIA-ME.txt`.

|   Ano | Número de Linhas | Meses sem Registro | Soma de Internações |
|------:|-----------------:|-------------------:|--------------------:|
| 2.023 |               96 |                  4 |              69.844 |
| 2.024 |               96 |                  2 |              70.591 |
| 2.025 |               96 |                  3 |              67.460 |

Tabela 1: Tabela de conferência das bases anuais de internações

**Tratamento dos valores ausentes:** Os meses sem registros
(identificados como `-` ou `NA`) foram marcados com
`teve_registro = FALSE` e convertidos para zero (`0`) na coluna
`internacoes` da tabela arrumada, permitindo calcular a medida relativa
(`internacoes / leitos`) e os totais anuais sem propagar `NA`. Essa
escolha altera a coluna `media_relativa` (a do HO06 cai de 4,13 para
3,67), mas não afeta a contagem das unidades ou identificação de
categorias, nem o `total_ano`.

## Sazonalidade

A análise da sazonalidade permite a observação do comportamento médio
das internações ao longo dos meses do ano, conforme ilustrado no
[Figura 1](#fig-sazonalidade).

![](analise-internacoes_files/figure-html/fig-sazonalidade-1.png)

Figura 1: Evolução mensal da média da medida relativa por ano

Como se observa na [Figura 1](#fig-sazonalidade), julho apresenta a
maior média global da medida relativa, enquanto dezembro registra a
menor média do período.

## Variações entre 2023 e 2025

Para avaliar a evolução temporal do período, a [Tabela 2](#tbl-2023) e a
[Tabela 3](#tbl-2025) detalham o panorama de internações e a medida
relativa para cada ano (2023 e 2025)

| Natureza     | Nº de Unidades | Total de Internações | Média Relativa |
|:-------------|---------------:|---------------------:|---------------:|
| Filantrópico |              3 |               27.102 |           3,37 |
| Privado      |              3 |               26.379 |           3,58 |
| Público      |              2 |               16.363 |           4,67 |

Tabela 2: Indicadores por categoria em 2023

| Natureza     | Nº de Unidades | Total de Internações | Média Relativa |
|:-------------|---------------:|---------------------:|---------------:|
| Filantrópico |              3 |               26.895 |           3,39 |
| Privado      |              3 |               26.144 |           3,49 |
| Público      |              2 |               14.421 |           4,14 |

Tabela 3: Indicadores por categoria em 2025

Entre o primeiro ano (2023) e o último (2025), a média da medida
relativa apresentou uma variação percentual de -4,18%. A comparação usa
a média da medida relativa em vez do total absoluto porque a média
pondera adequadamente a taxa por leito, permitindo uma comparação de
todos os hospitais em igualdade de condições, mostrando de forma justa
como a carga de atendimento realmente mudou ao longo do tempo. E a média
evita distorções causadas pela variação no número de meses sem registro
entre os anos.

## Diferenças entre categorias

As unidades hospitalares têm naturezas distintas, o que impacta a
distribuição da carga de internações por leito ao longo do período
analisado, como mostra a [Figura 2](#fig-categorias) e resume a
[Tabela 4](#tbl-resumo-cat).

![](analise-internacoes_files/figure-html/fig-categorias-1.png)

Figura 2: Distribuição da medida relativa por categoria hospitalar

| Natureza     | Nº de Unidades | Total Anual | Média Relativa |
|:-------------|---------------:|------------:|---------------:|
| Filantrópico |              3 |      82.293 |           3,43 |
| Privado      |              3 |      78.882 |           3,54 |
| Público      |              2 |      46.720 |           4,46 |

Tabela 4: Resumo das médias da medida relativa por categoria hospitalar

Como ilustram a [Figura 2](#fig-categorias) e a
[Tabela 4](#tbl-resumo-cat), a categoria Público apresenta a maior média
da medida relativa entre as unidades, enquanto a categoria Filantrópico
registra a menor média.

Na consolidação por unidade e por ano, o total geral de internações
registradas no período de 2023 a 2025 foi de 207.895.

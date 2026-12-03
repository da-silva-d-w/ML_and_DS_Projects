# Segmentação de Clientes para Área de Marketing com Machine Learning

Projeto desenvolvido por Denis W. da Silva, integrando **Python, Machine Learning e Microsoft Power BI**, com o objetivo de segmentar clientes de acordo com características demográficas e comportamentais, apoiando a análise de perfis e o planejamento de campanhas de marketing. A elaboração deste projeto foi inspirada no Capítulo 16 do curso *Microsoft Power BI Para Business Intelligence e Data Science*, da Data Science Academy (DSA).

_Este projeto também está disponível no repositório [Business Intelligence and Power BI Projects](https://github.com/da-silva-d-w/Projetos-de-Business-Intelligence-Power-BI), com os mesmos arquivos e documentação._

## Objetivos

- Aplicar técnicas de clusterização para identificar grupos de clientes com características semelhantes.
- Segmentar os clientes em três grupos utilizando o algoritmo K-Means.
- Analisar os perfis dos segmentos considerando idade, renda anual e pontuação de gastos.
- Comparar o tamanho e as características dos grupos identificados.
- Apresentar os resultados da clusterização em um dashboard interativo para apoiar estratégias de marketing.

## Etapas do Projeto

### 1. Análise e preparação dos dados

A primeira etapa foi realizada em Python, no Jupyter Notebook (`segmentacao.ipynb`), utilizando o dataset original `dados_clientes.csv`.

Foram selecionadas as variáveis relevantes para a clusterização:

- `idade`
- `renda_anual`
- `pontuacao_gastos`

A análise exploratória incluiu estatísticas descritivas, verificação de valores ausentes e inspeção das distribuições por meio de boxplots, com o objetivo de avaliar a necessidade de tratamento de dados e identificar possíveis valores discrepantes.

### 2. Padronização e clusterização

A análise exploratória indicou que as variáveis apresentavam escalas numéricas diferentes e que não foram identificados outliers nos boxplots. Com base nessas características, foi aplicado o `StandardScaler`, do Scikit-learn, para padronizar os dados antes da modelagem.

Em seguida, foi utilizado o algoritmo **K-Means**, configurado para identificar três grupos (`n_clusters=3`), conforme solicitado.

Os rótulos gerados pelo modelo foram adicionados ao dataset original na coluna `cluster`, resultando no arquivo `dados_clientes_com_clusters.csv`.

### 3. Análise e visualização no Power BI

O dataset com os segmentos identificados foi importado para o Power BI, no qual os resultados foram organizados em um dashboard com tema escuro e cores consistentes para cada grupo:

- **Segmento 0:** azul.
- **Segmento 1:** verde.
- **Segmento 2:** amarelo.

## Visualização

### Distribuição das Variáveis Numéricas

Os boxplots permitem visualizar a distribuição das variáveis idade, renda anual e pontuação de gastos, facilitando a identificação de possíveis valores discrepantes e das diferenças de escala entre elas.

![Distribuição das Variáveis Numéricas](distribuicao_das_variaveis_numericas.png)

### Dashboard de Segmentação de Clientes

![Dashboard de Segmentação de Clientes](print_dashboard.png)

## Funcionalidades

- **Quantidade de clientes por segmento:** gráfico de colunas que compara o tamanho dos três grupos.
- **Idade média por segmento:** gráfico de barras horizontais para comparação do perfil etário.
- **Renda anual média por segmento:** gráfico de pizza que apresenta a distribuição comparativa das médias de renda.
- **Pontuação média de gastos por segmento:** gráfico de funil para comparar as pontuações médias de consumo dos grupos.

## Resultados da Segmentação

A clusterização identificou três segmentos entre os 500 clientes analisados:

| Indicador | Segmento 0 | Segmento 1 | Segmento 2 |
|---|---:|---:|---:|
| Clientes | 173 | 185 | 142 |
| Idade média (anos) | 55,86 | 47,13 | 28,06 |
| Renda anual média | 54,3 mil | 119,6 mil | 65,2 mil |
| Pontuação média de gastos | 50,31 | 41,55 | 55,39 |

Os resultados permitem identificar perfis distintos de clientes:

- **Segmento 0:** reúne clientes mais velhos, com renda anual média menor que a dos demais grupos e pontuação de gastos intermediária.
- **Segmento 1:** concentra os clientes com maior renda anual média, mas apresenta a menor pontuação média de gastos.
- **Segmento 2:** reúne os clientes mais jovens, com renda anual média intermediária e a maior pontuação média de gastos.

Essa segmentação permite explorar diferenças entre os grupos e identificar oportunidades para estratégias de marketing mais direcionadas.

## Arquivos do Projeto

| Arquivo | Descrição |
|---|---|
| `segmentacao.ipynb` | Notebook com análise exploratória, padronização dos dados e aplicação do K-Means. |
| `dados_clientes.csv` | Dataset original utilizado na análise. |
| `dados_clientes_com_clusters.csv` | Dataset com os rótulos dos segmentos gerados pelo modelo. |
| `Segmentacao_de_Clientes_para_Area_de_Marketing.pbix` | Dashboard desenvolvido no Power BI. |
| `distribuicao_das_variaveis_numericas.png` | Boxplots utilizados na análise exploratória das variáveis. |
| `print_dashboard.png` | Captura de tela do dashboard. |

## Como utilizar

**Para executar a etapa de Machine Learning:**

1. Baixe os arquivos deste repositório.
2. Abra `segmentacao.ipynb` em um ambiente Jupyter Notebook.
3. Certifique-se de que o arquivo `dados_clientes.csv` esteja no mesmo diretório do notebook.
4. Execute as células em sequência para realizar a análise exploratória, padronização e clusterização.
5. O notebook gera o arquivo `dados_clientes_com_clusters.csv`, utilizado como fonte de dados do dashboard.

**Para visualizar o dashboard:**

1. Abra `Segmentacao_de_Clientes_para_Area_de_Marketing.pbix` no Power BI Desktop.
2. Para atualizar os dados, abra o Power Query e acesse **Página Inicial → Gerenciar Parâmetros**.
3. Configure `CaminhoDataset` com o caminho completo do arquivo `dados_clientes_com_clusters.csv` em seu computador.
4. Confirme a alteração e selecione **Fechar e Aplicar**.

**Observação:** o dashboard já contém os dados carregados. A configuração do parâmetro é necessária apenas para atualizar a fonte de dados.

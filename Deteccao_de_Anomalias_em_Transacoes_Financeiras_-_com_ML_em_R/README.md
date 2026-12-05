

# Detecção de Anomalias em Transações Financeiras com Machine Learning em R

Projeto desenvolvido por Denis W. da Silva, integrando **R, Machine Learning e Microsoft Power BI**, com o objetivo de identificar transações financeiras potencialmente atípicas por meio do algoritmo Isolation Forest e apresentar os resultados em um dashboard interativo. A elaboração deste projeto foi inspirada no Capítulo 17 do curso *Microsoft Power BI Para Business Intelligence e Data Science*, da Data Science Academy (DSA).

_Este projeto também está disponível no repositório [Business Intelligence and Power BI Projects](https://github.com/da-silva-d-w/Projetos-de-Business-Intelligence-Power-BI), com os mesmos arquivos e documentação._

## Objetivos

- Treinar um modelo de Machine Learning não supervisionado para identificar padrões atípicos em transações financeiras.
- Analisar as pontuações de anomalia (*Anomaly Scores*) geradas pelo modelo e definir um limite para classificação.
- Aplicar o modelo a novas transações, classificando os registros como normais ou potencialmente anômalos.
- Integrar os resultados ao Power BI para explorar e comparar os registros classificados.

## Etapas do Projeto

### 1. Carregamento e exploração dos dados históricos

Os dados históricos, compostos por 650 transações financeiras, foram carregados no R para utilização no treinamento do modelo.

### 2. Treinamento do modelo e análise das pontuações

O algoritmo **Isolation Forest**, disponibilizado pelo pacote `solitude`, foi treinado com os dados históricos por meio do método `fit()`.

Em seguida, o modelo foi aplicado aos próprios dados históricos para calcular os respectivos *Anomaly Scores*. A distribuição dessas pontuações foi analisada por meio de um gráfico de densidade, que evidenciou uma concentração expressiva de registros em torno de 0,585 e uma cauda à direita, indicando a presença de observações com pontuações mais elevadas.

Com base nessa distribuição, foi definido o limite de classificação em **0,62**. Registros com pontuação superior a esse valor foram considerados anômalos, enquanto os demais foram classificados como normais.

### 3. Classificação de novas transações

O modelo treinado foi aplicado a um novo conjunto de dados, composto por 2.525 transações. As pontuações geradas foram utilizadas para classificar os registros de acordo com o limite definido na etapa anterior.

Os resultados foram exportados para um arquivo CSV, contendo os dados das transações, seus respectivos *Anomaly Scores* e o status atribuído a cada registro.

### 4. Desenvolvimento do dashboard no Power BI

O arquivo CSV gerado pelo script em R foi utilizado como fonte de dados no Power BI. Foram desenvolvidas visualizações para analisar a distribuição das pontuações, a proporção de registros classificados como normais ou anômalos e as diferenças entre os grupos identificados.

## Visualizações

### Distribuição dos Anomaly Scores históricos

Gráfico de densidade das pontuações calculadas sobre os dados históricos, utilizado como referência para a definição do limite de classificação.

![Distribuição de Densidade do Anomaly Score](Distribuicao_de_Densidade_do_Anomaly_Score.png)

### Dados históricos

Visualização das transações históricas, destacando a distribuição dos registros de acordo com as pontuações de anomalia e o limite estabelecido.

![Dados Históricos - Normais x Anomalias](Dados_Historicos_-_Normais_x_Anomalias.png)

### Novas transações

Visualização das novas transações classificadas pelo modelo, permitindo observar a distribuição dos registros normais e potencialmente anômalos.

![Dados Novos - Normais x Anomalias](Dados_Novos_-_Normais_x_Anomalias.png)

### Comparação entre os grupos

Boxplot utilizado para comparar a distribuição dos *Anomaly Scores* entre as transações classificadas como normais e anômalas.

![Boxplot - Dados Novos - Anomalias x Normais](box_plot_-_dados_novos_-_anomalias_x_normais.png)

### Dashboard no Power BI

O dashboard reúne indicadores e visualizações para explorar os resultados da classificação, incluindo a quantidade de transações por status, a distribuição dos *Anomaly Scores* e a comparação entre os grupos identificados.

![Dashboard](print_dashboard.png)

## Principais Recursos do Dashboard

- **Total de registros por status:** proporção de transações classificadas como normais ou anômalas.
- **Total de registros por Anomaly Score:** distribuição das transações conforme suas pontuações, com indicação do limite de classificação.
- **Boxplot por status e Anomaly Score:** comparação da distribuição das pontuações entre os grupos.
- **Pontuação média por status:** comparação das médias dos *Anomaly Scores* dos registros normais e anômalos.

## Resultados

A aplicação do modelo às 2.525 novas transações resultou na seguinte distribuição:

| Classificação | Quantidade | Percentual |
|---|---:|---:|
| Normais | 2.477 | 98,1% |
| Anômalas | 48 | 1,9% |
| **Total** | **2.525** | **100%** |

As transações classificadas como anômalas apresentaram pontuações médias superiores às das transações normais, conforme observado no dashboard:

- **Anomalias:** Anomaly Score médio de 0,65.
- **Normais:** Anomaly Score médio de 0,59.

Os resultados demonstram a aplicação do Isolation Forest na identificação de registros com características potencialmente atípicas em um conjunto de transações financeiras. A classificação representa uma sinalização baseada nas pontuações do modelo e no limite estabelecido, não uma confirmação de fraude.

## Arquivos do Projeto

| Arquivo | Descrição |
|---|---|
| `Deteccao_de_Anomalias_em_Transacoes_Financeiras.R` | Script em R responsável pelo treinamento do modelo, cálculo dos Anomaly Scores e classificação das novas transações. |
| `dados_historicos.csv` | Conjunto de dados históricos utilizado no treinamento do modelo. |
| `novos_dados.csv` | Conjunto de novas transações submetidas ao modelo. |
| `previsoes_novos_dados.csv` | Resultado da classificação das novas transações, utilizado como fonte de dados no Power BI. |
| `Distribuicao_de_Densidade_do_Anomaly_Score.png` | Gráfico de densidade dos Anomaly Scores históricos, utilizado como referência para definir o limite de classificação. |
| `Dados_Historicos_-_Normais_x_Anomalias.png` | Visualização da distribuição dos registros históricos. |
| `Dados_Novos_-_Normais_x_Anomalias.png` | Visualização da distribuição das novas transações classificadas. |
| `box_plot_-_dados_novos_-_anomalias_x_normais.png` | Boxplot para comparação dos Anomaly Scores entre os grupos. |
| `Deteccao_de_Anomalias_em_Transacoes_Financeiras_-_com_R.pbix` | Arquivo do dashboard desenvolvido no Power BI. |
| `print_dashboard.png` | Captura de tela do dashboard. |

## Como Utilizar

### 1. Executar o script em R

- Instale o R e o RStudio.
- Abra o arquivo `Deteccao_de_Anomalias_em_Transacoes_Financeiras.R`.
- Certifique-se de que os arquivos `dados_historicos.csv` e `novos_dados.csv` estejam no diretório de trabalho do R.
- Execute o script. Os pacotes necessários serão instalados e carregados, o modelo será treinado e as novas transações serão classificadas.
- Ao final da execução, será gerado o arquivo `previsoes_novos_dados.csv`.

### 2. Atualizar o dashboard no Power BI

- Abra o arquivo `Deteccao_de_Anomalias_em_Transacoes_Financeiras_-_com_R.pbix`.
- No Power BI Desktop, acesse **Transformar dados > Gerenciar Parâmetros**.
- Atualize o parâmetro `CaminhoDataset` com o caminho completo do arquivo `previsoes_novos_dados.csv` gerado pelo script.
- Clique em **Fechar e Aplicar** para atualizar os dados do relatório.


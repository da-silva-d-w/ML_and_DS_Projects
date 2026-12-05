# Machine Learning and Data Science Projects

Coleção de projetos práticos voltados à Análise de Dados, Ciência de Dados e Machine Learning, abrangendo diferentes etapas do fluxo de trabalho, como análise exploratória, pré-processamento de dados, engenharia de atributos, desenvolvimento de modelos, avaliação e interpretação de resultados.

## Projetos

### Bank Marketing

![Completed](https://img.shields.io/badge/Status-Completed-brightgreen)

Projeto de classificação binária utilizando o conjunto de dados [Bank Marketing](https://archive.ics.uci.edu/dataset/222/bank+marketing), disponibilizado pelo UCI Machine Learning Repository. O objetivo é prever se um cliente aceitará a oferta de um depósito a prazo após uma campanha de marketing.

O projeto aborda análise exploratória e pré-processamento de dados, engenharia de atributos, tratamento do desbalanceamento de classes, comparação e otimização de modelos, além da seleção de limiares de decisão (thresholds). Também são investigados dois cenários de previsão: com e sem a variável `duration`.

**Tecnologias:** Python, Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn e XGBoost.


### Classificação de Cargas Elétricas

![In Progress](https://img.shields.io/badge/Status-In%20Progress-yellow)

Projeto de análise exploratória e classificação multiclasse utilizando um conjunto de dados de consumo de energia elétrica em uma instalação industrial. O objetivo é investigar padrões de consumo e características elétricas associados a diferentes níveis de carga (Light Load, Medium Load e Maximum Load), desenvolvendo modelos de Machine Learning para identificar essas categorias.

**Tecnologias:** Python, Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn e XGBoost.


### Segmentação de Clientes para Área de Marketing

![Completed](https://img.shields.io/badge/Status-Completed-brightgreen)

Projeto de clusterização utilizando o algoritmo K-Means para segmentar clientes em três grupos com base em idade, renda anual e pontuação de gastos. O trabalho envolve análise exploratória, verificação de valores ausentes, inspeção de valores discrepantes, padronização com StandardScaler e interpretação dos segmentos identificados. Os resultados são exportados para um dataset utilizado posteriormente em um dashboard do Power BI.

**Tecnologias:** Python, Pandas, Matplotlib, Scikit-learn e Microsoft Power BI.


### Detecção de Anomalias em Transações Financeiras

![Completed](https://img.shields.io/badge/Status-Completed-brightgreen)

Projeto de detecção de anomalias utilizando o algoritmo Isolation Forest em R. O modelo é treinado com dados históricos, gera *Anomaly Scores* para novas transações e aplica um limite de classificação para identificar registros potencialmente atípicos. Os resultados são exportados em CSV e utilizados em um dashboard do Power BI.

**Tecnologias:** R, dplyr, ggplot2, solitude e Microsoft Power BI.



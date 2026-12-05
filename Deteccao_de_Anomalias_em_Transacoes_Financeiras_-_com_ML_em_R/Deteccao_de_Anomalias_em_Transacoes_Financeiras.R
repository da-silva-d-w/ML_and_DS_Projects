# ------------------------------------------------------------------------------------------------------------
# Detecção de Anomalias em Transações Financeiras
# Autor: Denis W. da Silva
# Referência: Data Science Academy, Microsoft Power BI Para Business Intelligence e Data Science, Capítulo 8
# ------------------------------------------------------------------------------------------------------------

# ------------------------------------------------------------------------------------------------------------
# 1. Configurar ambiente e pacotes

# Verificar o diretório (pasta) atual onde o R está lendo e salvando arquivos
getwd()

# Instalar os pacotes necessários (rodar só uma vez)
install.packages("tidyverse")
install.packages("dplyr")
install.packages("solitude")
install.packages(c("future", "future.apply"), type = "binary") # Versão pré-compilada para evitar exigência de Rtools
install.packages("ggplot2")
install.packages("readr")

# Carregar os pacotes na memória para uso nesta sessão do R
library(tidyverse) # Conjunto de pacotes para ciência de dados (inclui dplyr, ggplot2 e readr)
library(dplyr)     # Manipulação de tabelas (filtros, criação de colunas, ordenação)
library(solitude)  # Implementação do algoritmo Isolation Forest para detecção de anomalias
library(ggplot2)   # Criação de gráficos
library(readr)     # Leitura de arquivos CSV


# ------------------------------------------------------------------------------------------------------------
# 2. Treinar modelo

# Carregar o arquivo CSV com as transações antigas para ensinar 
# ao modelo o que é "normal" e o que é "anomalia"
dados_historicos_dsa <- read_csv("dados_historicos.csv")

# Abrir uma aba no RStudio para visualizar a tabela importada
View(dados_historicos_dsa)

# Abrir a documentação de ajuda do algoritmo isolationForest (caso tenhamos dúvidas)
?isolationForest

# Instanciar um objeto vazio do modelo de Machine Learning Isolation Forest
modelo_ml_dsa = isolationForest$new()

# Treinar o modelo usando os dados históricos (vai construir as árvores de isolamento)
modelo_ml_dsa$fit(dados_historicos_dsa)

# Aplicar o modelo nos próprios dados históricos para avaliar o comportamento do treino:
previsoes_historico = dados_historicos_dsa %>%
  modelo_ml_dsa$predict() %>%         # Calcula o índice de anomalia (anomaly_score) de cada linha
  arrange(desc(anomaly_score))        # Ordena da maior pontuação (mais anômalo) para a menor

# Visualizar a tabela com as pontuações calculadas
View(previsoes_historico)

# Gerar um gráfico de densidade para visualizar onde se concentra a maioria das pontuações
plot(density(previsoes_historico$anomaly_score))
# O gráfico parece sugerir 0.62 como um bom threshold

# ------------------------------------------------------------------------------------------------------------
# 3. Separar normais x anomalias e visualizar dados históricos

# Registros com anomaly_score acima de 0.62 serão considerados anomalias
# Vamos extrair as linhas que ultrapassaram esse limite
indices_historico = previsoes_historico[which(previsoes_historico$anomaly_score > 0.62)]

# Separar a base histórica em duas tabelas usando os IDs filtrados:
anomalias_historico = dados_historicos_dsa[indices_historico$id, ]   # Apenas transações anômalas
view(anomalias_historico) # Caso queira visualizar a tabela criada

normais_historico   = dados_historicos_dsa[-indices_historico$id, ]  # O sinal '-' exclui os IDs anômalos (sobram os normais)
view(normais_historico) # Caso queira visualizar a tabela criada

colors() # Caso queiramos listar todas as cores disponíveis por nome no R

# Aqui vamos criar um fráfico de dispersão comparando Transação 1 x Transação 2 nos dados históricos
ggplot() +    # Inicia a construção do gráfico vazio (pois os dados virão separadamente em cada camada abaixo)
  
  # Camada 1: Pontos normais em azul
  geom_point(
    data = normais_historico,                 # Define a tabela com as transações normais
    mapping = aes(transacao1, transacao2),    # Mapeia a coluna 'transacao1' no eixo X e 'transacao2' no eixo Y
    col = "#118DFF",                          # Define a cor azul para esses pontos
    alpha = 0.5                               # Define 50% de transparência para visualizar pontos sobrepostos nas nuvens
  ) + 
  
  # Camada 2: Pontos anômalos em vermelho escuro
  geom_point(
    data = anomalias_historico,               # Define a tabela apenas com as anomalias detectadas
    mapping = aes(transacao1, transacao2),    # Mapeia as mesmas colunas nos eixos X e Y
    col = "#A61C1C",                          # Define a cor vermelho escuro
    alpha = 0.85                              # Define 85% de opacidade para destacar bem as anomalias
  ) +
  
  # Aqui vamos definir os textos do título principal e dos rótulos dos eixos
  labs(
    title = "Dados Históricos: Transações Normais vs. Anomalias", # Texto do título superior
    x = "Transação 1",                                           # Texto do eixo horizontal (X)
    y = "Transação 2"                                            # Texto do eixo vertical (Y)
  ) +
  
  # Aplicar um visual limpo com fundo branco e linhas de grade suaves
  theme_minimal() +
  
  # Ajustes finos na aparência dos textos do gráfico
  theme(
    plot.title = element_text(hjust = 0.5) # Centraliza o título (hjust = 0.5)
  )


# ------------------------------------------------------------------------------------------------------------
# 4. Fazer previsões em novos dados

# Carregar a nova base de transações que queremos auditar
novos_dados_dsa <- read.csv("novos_dados.csv")
View(novos_dados_dsa)

# Usar o modelo já treinado para calcular o anomaly_score dos novos registros
previsoes_novos_dados = modelo_ml_dsa$predict(novos_dados_dsa)

# Aplicar a mesma regra de corte (> 0.62) para identificar as anomalias nos novos dados
indices_novos_dados = previsoes_novos_dados[which(previsoes_novos_dados$anomaly_score > 0.62)]

# Separar os novos dados em dois grupos para plotagem
anomalias_novos_dados = novos_dados_dsa[indices_novos_dados$id, ]
view(anomalias_novos_dados) # Caso queira visualizar a tabela criada
normais_novos_dados   = novos_dados_dsa[-indices_novos_dados$id, ]
view(normais_novos_dados) # Caso queira visualizar a tabela criada

# Gráfico de dispersão das previsões nos novos dados
ggplot() + 
  geom_point(data = normais_novos_dados, 
             mapping = aes(transacao1, transacao2), 
             col = "#118DFF", 
             alpha = 0.5) + 
  geom_point(data = anomalias_novos_dados, 
             mapping = aes(transacao1, transacao2), 
             col = "#A61C1C", 
             alpha = 0.85) +
  labs(title = "Dados Novos: Previsão de Normais vs. Anomalias",
       x = "Transação 1",
       y = "Transação 2") +
  theme_minimal() + # Tema simples
  theme(
    plot.title = element_text(hjust = 0.5) # Centralizar título
  )


# ------------------------------------------------------------------------------------------------------------
# 5. Preparar dados para o Power BI

# Arredondar a coluna 'anomaly_score' para 2 casas decimais para facilitar a leitura no dashboard
previsoes_novos_dados <- previsoes_novos_dados %>%
  mutate(anomaly_score = round(anomaly_score, 2))
View(previsoes_novos_dados) # Visualizar arredondamento

# Criar a coluna categórica 'status' ("anomalia" ou "normal") com base na regra > 0.62
previsoes_novos_dados <- previsoes_novos_dados %>%
  mutate(status = ifelse(anomaly_score > 0.62, "anomalia", "normal"))

View(previsoes_novos_dados) # Visualizar novas labels

# ------------------------------------------------------------------------------------------------------------
# 6. Fazer um boxplot

ggplot(previsoes_novos_dados, aes(x = status, y = anomaly_score, fill = status)) +
  geom_boxplot(
    outlier.colour = "black", # Cor preta para os pontos fora dos bigodes (outliers)
    outlier.shape = 16,       # Formato de bolinha sólida
    outlier.size = 3,         # Tamanho dos pontos
    alpha = 0.85,             # Leve transparência nas caixas
    width = 0.5               # Largura das caixas
  ) +
  labs(
    title = "Box Plot de Anomalias e Normais (Dados Novos)",
    x = NULL, # Remove o título do eixo X ("Status")
    y = "Anomaly Score"
  ) +
  scale_fill_manual(values = c("anomalia" = "#A61C1C", "normal" = "#118DFF")) +
  theme_minimal(base_size = 14) +
  theme(
    legend.position = "none", # Remove a legenda lateral
    axis.text = element_text(size = 12, color = "gray20", face = "bold"), # Destaca os rótulos dos eixos
    axis.title = element_text(size = 10, color = "black", face = "bold"), # Destaca o título do eixo Y
    panel.grid.minor = element_blank(), # Remove grades secundárias
    panel.grid.major.x = element_blank(), # Remove grades verticais
    plot.title = element_text(hjust = 0.5) # Centralizar título
  )


# ------------------------------------------------------------------------------------------------------------
# 7. Exportar resultados como CSV

# Salvar a tabela final tratada para ser importada no Power BI
write.csv(previsoes_novos_dados, "previsoes_novos_dados.csv")

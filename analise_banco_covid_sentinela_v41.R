# Pacotes -----------------------------------------------------------------
#Instalação de Pacotes e carrega as Bibliotecas

library("compareGroups")  # Provides functions for descriptive and inferential statistical analysis of grouped data.
library("cowplot")  # Allows for easy creation of complex plots and layouts.
library("data.table")  # Provides enhanced data manipulation capabilities.
library("dplyr")  # Offers a set of functions for data manipulation and transformation.
library("Formula")  # Provides a framework for specifying statistical models.
library("foreign")  # Enables reading and writing data in other file formats.
library("ggplot2")  # A powerful package for data visualization.
library("glmnet")  # Implements Lasso and elastic-net regularized generalized linear models.
library("gplots")  # Contains various plotting functions and enhancements for base graphics.
library("gtsummary")  # Creates beautiful and customizable tables for summary statistics.
library("haven")  # Enables reading and writing SPSS, Stata, and SAS data files.
library("Hmisc")  # Provides miscellaneous functions for data analysis and graphics.
library("janitor")  # Offers simple functions for data cleaning and tabulation.
library("jpeg")  # Allows for reading and writing JPEG images.
library("kableExtra")  # Enhances the appearance of tables in knitr.
library("lars")  # Implements least angle regression and lasso algorithms.
library("lattice")  # Provides a powerful and elegant system for visualizing multivariate data.
library("lubridate")  # Simplifies working with dates and times.
library("missForest")  # Implements non-parametric missing value imputation using random forests.
library("missRanger")  # Performs missing value imputation using random forests.
library("pROC")  # Computes and displays ROC curves and other diagnostic measures.
library("readr")  # Offers a fast and friendly way to read rectangular data files.
library("readxl")  # Enables reading Excel files.
library("ROCR")  # Implements performance measures for classification algorithms.
library("rms")  # Provides functions for regression modeling and predictive modeling.
library("sjlabelled")  # Labels variables and values in data frames.
library("sjmisc")  # Contains various utility functions for data analysis and visualization.
library("sjPlot")  # Creates beautiful and customizable plots for data analysis.
library("skimr")  # Provides a compact summary of data frame variables.
library("stringi")  # Implements powerful string processing capabilities.
library("stringr")  # Offers user-friendly string manipulation functions.
library("survival")  # Implements survival analysis methods and functions.
library("table1")  # Produces descriptive statistics tables.
library("tidyverse")  # A collection of packages for data manipulation and visualization.
library("visdat")
library(ggplot2)
library(VennDiagram)
library(gt)
library(dplyr)

# Guia de Uso Pacote CompareGroups
#http://rstudio-pubs-static.s3.amazonaws.com/234038_ad78275f926c4df3b90650308dfde194.html
#o Melhor pacote descritivo de Dados


# Dataset load ------------------------------------------------------------
#Importando banco de dados
#setwd("~/Downloads")
#dados <- read_excel("Banco COVID-19 SENTINELA PARA R 2023_raf.xlsx")   

# Configurando o diretório de trabalho
setwd("C:/Users/lucas/OneDrive/Área de Trabalho/Doutorado/Análises em R Covid")

# Lendo o arquivo Excel
dados <- read_excel("Banco COVID-19 SENTINELA PARA R 2023_raf.xlsx")



# Ajusta os dados ---------------------------------------------------------
# Alterando os nomes das variáveis do banco de dados para nomes sem caracteres especiais
#e variáveis de interesse em inglês
###mODELO NOVO DE AJEITA COM vetor####
#Set new names for the columns (if desired)
new_names <- c("linkage",
               "id_2",
               "id",
               "data_atualizacao",
               "unidade_de_saude_notificante",
               "cycle",
               "nome_do_paciente",
               "cpf_do_paciente",
               "skin_color",
               "sex",
               "data_de_nascimento1",
               "profissao",
               "logradouro_residencia",
               "numero_residencia",
               "complemento_residencia",
               "bairro_residencia",
               "cep_residencia",
               "telefone",
               "e_mail",
               "city",
               "schooling",
               "flu_syndrome_in_last_30_days",
               "anosmia",
               "tiredness",
               "headache",
               "nasal_congestion",
               "conjunctivitis",
               "runny_nose",
               "diarrhea",
               "difficulty_breathing",
               "sore_throat",
               "body_ache",
               "fever",
               "loss_of_smell",
               "loss_of_taste",
               "cough",
               "sinais_e_sintomas_outros___especifique",
               "outros_sinais_e_sintomas",
               "cancer",
               "diabetes",
               "cardiovascular_disease",
               "hepatic_disease",
               "chronic_kidney_disease",
               "chronic_respiratory_disease",
               "hipertension",
               "hiv",
               "another_immunodeficiency",
               "overweigth",
               "tuberculosis",
               "comorbidades_outras___especifique",
               "outras_comorbidades",
               "social_isolation",
               "use_of_mask_on_the_street",
               "uso_de_mascara_com_que_frequencia?",
               "alcohol_gel_use",
               "uso_de_alcool_gel_com_que_frequencia?",
               "data_da_coleta_do_teste_rapido",
               "igm_result",
               "igg_result",
               "regional_de_cadastro",
               "laboratorio_de_cadastro",
               "cnes_laboratorio_de_cadastro",
               "unidade_solicitante",
               "cnes_unidade_solicitante",
               "municipio_do_solicitante",
               "ibge_municipio_solicitante",
               "estado_do_solicitante",
               "nome_profissional_de_saude",
               "data_da_solicitacao",
               "data_do_1º_sintomas",
               "num__notificacao_sinan",
               "agravo_sinan",
               "cid_agravo_sinan",
               "data_notificacao_sinan",
               "unidade_notificacao_sinan",
               "cnes_unidade_notificacao_sinan",
               "municipio_notificacao_sinan",
               "ibge_municipio_notificacao_sinan",
               "paciente",
               "data_de_nascimento2",
               "age",
               "tipo_idade",
               "sexo_y",
               "idade_gestacional",
               "nationality",
               "raca_cor",
               "etnia",
               "tipo_doc__paciente_1",
               "documento_paciente_1",
               "tipo_doc__paciente_2",
               "documento_paciente_2",
               "nome_da_mae",
               "endereco",
               "bairro",
               "cep_de_residencia",
               "municipio_de_residencia",
               "city_code",
               "estado_de_residencia",
               "pais_de_residencia",
               "zona",
               "telefone_de_contato",
               "numero_interno",
               "exame",
               "metodologia",
               "data_de_cadastro",
               "material_biologico",
               "localizacao",
               "material_clinico",
               "amostra",
               "codigo_da_amostra",
               "data_da_coleta",
               "hora_da_coleta",
               "usou_medicamento",
               "medicamento",
               "data_uso_antibiotico",
               "kit",
               "fabricante",
               "lote_do_kit",
               "reteste",
               "data_do_encaminhamento",
               "data_do_recebimento",
               "data_inicio_do_processamento",
               "data_do_processamento",
               "laboratorio_responsavel",
               "cnes_laboratorio_responsavel",
               "laboratorio_de_execucao",
               "cnes_laboratorio_de_execucao",
               "data_da_liberacao",
               "status_exame",
               "laboratorio_externo",
               "cnes_laboratorio_externo",
               "resultado",
               "rt_pcr_result",
               "data_ciclo_1",
               "data_ciclo_2",
               "ciclo",
               "missings"
               )
#Aqui aplica o vetor ao comando colnames
colnames(dados) <- new_names



#Modifica a etiquetas das variaveis=============
#Jeito Novo menor com uso de vetor:
old_labels <- colnames(dados)
new_labels <- c("linkage",
                 "id.2",
                 "id",
                 "Data.Atualização",
                 "Unidade.de.Saúde.Notificante",
                 "Ciclo.de.coleta",
                 "Nome.do.Paciente",
                 "CPF.do.Paciente",
                 "Cor./.Raça",
                 "Sexo.x",
                 "Data.de.nascimento",
                 "Profissão",
                 "Logradouro-Residência",
                 "Número-Residência",
                 "Complemento-Residência",
                 "Bairro-Residência",
                 "CEP-Residência",
                 "Telefone",
                 "E-mail",
                 "Cidade/Município-Residência",
                 "Escolaridade",
                 "Sinais.e.sintomas.sugestivos.de.síndrome.gripal.nos.últimos.30.dias?",
                 "Sinais.e.Sintomas-Anosmia",
                 "Sinais.e.Sintomas-Cansaço",
                 "Sinais.e.Sintomas-Cefaleia.ou.Dor.de.cabeça",
                 "Sinais.e.Sintomas-Congestão.nasal",
                 "Sinais.e.Sintomas-Conjuntivite",
                 "Sinais.e.Sintomas-Coriza",
                 "Sinais.e.Sintomas-Diarréia",
                 "Sinais.e.Sintomas-Dificuldade.de.respirar",
                 "Sinais.e.Sintomas-Dor.de.garganta",
                 "Sinais.e.Sintomas-Dor.no.corpo",
                 "Sinais.e.Sintomas-Febre",
                 "Sinais.e.Sintomas-Perda.de.olfato",
                 "Sinais.e.Sintomas-Perda.de.paladar",
                 "Sinais.e.Sintomas-Tosse",
                 "Sinais.e.Sintomas-Outros.-.especifique",
                 "Outros.sinais.e.sintomas",
                 "Comorbidades-Cancer",
                 "Comorbidades-Diabetes",
                 "Comorbidades-Doença.cardiovascular",
                 "Comorbidades-Doença.hepática",
                 "Comorbidades-Doença.renal.crônica",
                 "Comorbidades-Doença.respiratória.crônica",
                 "Comorbidades-Hipertensão",
                 "Comorbidades-HIV-AIDS",
                 "Comorbidades-Outra.imunodeficiência",
                 "Comorbidades-Sobrepeso.ou.obesidade",
                 "Comorbidades-Tuberculose",
                 "Comorbidades-Outras.-.especifique",
                 "Outras.comorbidades",
                 "Fez.isolamento.social?",
                 "Uso.de.máscara.na.rua?",
                 "Uso.de.máscara.com.que.frequência?",
                 "Uso.de.álcool.gel?",
                 "Uso.de.álcool.gel.com.que.frequência?",
                 "Data.da.coleta.do.Teste.Rápido",
                 "Resultado.do.teste.rápido.-.IgM",
                 "Resultado.do.teste.rápido.-.IGG",
                 "Regional.de.Cadastro",
                 "Laboratório.de.Cadastro",
                 "CNES.Laboratório.de.Cadastro",
                 "Unidade.Solicitante",
                 "CNES.Unidade.Solicitante",
                 "Municipio.do.Solicitante",
                 "IBGE.Município.Solicitante",
                 "Estado.do.Solicitante",
                 "Nome.Profissional.de.Saúde",
                 "Data.da.Solicitação",
                 "Data.do.1º.Sintomas",
                 "Núm..Notificação.Sinan",
                 "Agravo.Sinan",
                 "CID.Agravo.Sinan",
                 "Data.Notificação.Sinan",
                 "Unidade.Notificação.Sinan",
                 "CNES.Unidade.Notificação.Sinan",
                 "Município.Notificação.Sinan",
                 "IBGE.Município.Notificação.SINAN",
                 "Paciente",
                 "Data.de.Nascimento",
                 "Idade",
                 "Tipo.Idade",
                 "Sexo.y",
                 "Idade.Gestacional",
                 "Nacionalidade",
                 "Raça.Cor",
                 "Etnia",
                 "Tipo.Doc..Paciente.1",
                 "Documento.Paciente.1",
                 "Tipo.Doc..Paciente.2",
                 "Documento.Paciente.2",
                 "Nome.da.Mãe",
                 "Endereço",
                 "Bairro",
                 "CEP.de.Residência",
                 "Municipio.de.Residência",
                 "IBGE.Município.de.Residência",
                 "Estado.de.Residência",
                 "País.de.Residência",
                 "Zona",
                 "Telefone.de.Contato",
                 "Número.Interno",
                 "Exame",
                 "Metodologia",
                 "Data.de.Cadastro",
                 "Material.Biológico",
                 "Localização",
                 "Material.Clínico",
                 "Amostra",
                 "Código.da.Amostra",
                 "Data.da.Coleta",
                 "Hora.da.Coleta",
                 "Usou.Medicamento",
                 "Medicamento",
                 "Data.Uso.Antibiótico",
                 "Kit",
                 "Fabricante",
                 "Lote.do.Kit",
                 "Reteste",
                 "Data.do.Encaminhamento",
                 "Data.do.Recebimento",
                 "Data.Início.do.Processamento",
                 "Data.do.Processamento",
                 "Laboratório.Responsável",
                 "CNES.Laboratório.responsável",
                 "Laboratório.de.Execução",
                 "CNES.Laboratório.de.Execução",
                 "Data.da.Liberação",
                 "Status.Exame",
                 "Laboratório.Externo",
                 "CNES.Laboratório.Externo",
                 "Resultado",
                 "Coronavírus.SARS.CoV2",
                 "Data ciclo...134",
                 "Data ciclo...135",
                 "Ciclo",
                 "Missings"
                )

names(dados)[old_labels] <- new_labels

## Ajeita as variaveis sime não para 1 e 2 e factorial===========
# 
# sim_nao_vars <- sapply(dados, function(x) is.character(x) && any(x %in% c("Sim", "Não")))
# 
# sim_nao_cols <- names(sim_nao_vars)[sim_nao_vars]
# 
# dados <- dados %>%  mutate(across(all_of(sim_nao_cols), ~ factor(. == "Sim", levels = c(FALSE, TRUE), labels = c("Não", "Sim"))))
# 
#Converte as variaveis de caracteres em factores neste caso considera que as que tiverem até 5 niveis-------
dados <- dados %>% 
  mutate_if(function(x) is.character(x) && nlevels(factor(x)) < 5, as.factor)






## Exercícios para avaliar as variáveis==========
describe(dados) 
#summary(dados)
#describe(dat_maric_selec) 
#summary(imputed_data_2)
#dat_maric_selec  %>%  tbl_summary()
#dat_maric_selec_cycle  %>%  tbl_summary(rt_pcr_result_pos)








#gera uma função para descrever as colunas em lista
# get list of columns
custom_glimpse <- function(df) {
  data.frame(
    col_name = colnames(df),
    col_index = 1:ncol(df),
    col_class = unlist(sapply(df[, -1], class)),
    row.names = NULL
    
  )
}

custom_glimpse(dados)




## Criar Nova Variável RT_PCR, a partir da variável RT_PCR_Result, juntando inconclusivo e não detectável====
### Esta Versão é melhor ####

dados <- dados %>%
  mutate(rt_pcr_result_pos = case_when(
    rt_pcr_result %in% c("Inconclusivo", "Não Detectável") ~ "Não",
    rt_pcr_result == "Detectável" ~ "Sim",
    TRUE ~ as.character(rt_pcr_result)
  )) %>%
  mutate(rt_pcr_result_pos = as.factor(rt_pcr_result_pos))

#CriA AS NOVAS VARIAVEIS----------

# Criar Nova Variável Anosmia_Total, a partir da junção das variáveis Anosmia e Loss_of_Smell

dados$anosmia_total <- ifelse(dados$loss_of_smell == "Sim" | dados$anosmia == "Sim", "Sim", "Não")

# Criar Novas Variáveis Symptomatic, Asymptomatic e Respiratory_Symptomatic

dados$symptomatic <- ifelse(dados$flu_syndrome_in_last_30_days == "Sim" |
                              dados$anosmia == "Sim" |
                              dados$tiredness == "Sim" |
                              dados$headache == "Sim" |
                              dados$nasal_congestion == "Sim" |
                              dados$conjunctivitis == "Sim" |
                              dados$runny_nose == "Sim" |
                              dados$diarrhea == "Sim" |
                              dados$difficulty_breathing == "Sim" |
                              dados$sore_throat == "Sim" |
                              dados$body_ache == "Sim" |
                              dados$fever == "Sim" |
                              dados$loss_of_smell == "Sim" |
                              dados$loss_of_taste == "Sim" |
                              dados$cough == "Sim", "Sim", "Não")


dados$asymptomatic <- ifelse(dados$flu_syndrome_in_last_30_days == "Não" |
                               dados$anosmia == "Não" |
                               dados$tiredness == "Não" |
                               dados$headache == "Não" |
                               dados$nasal_congestion == "Não" |
                               dados$conjunctivitis == "Não" |
                               dados$runny_nose == "Não" |
                               dados$diarrhea == "Não" |
                               dados$difficulty_breathing == "Não" |
                               dados$sore_throat == "Não" |
                               dados$body_ache == "Não" |
                               dados$fever == "Não" |
                               dados$loss_of_smell == "Não" |
                               dados$loss_of_taste == "Não" |
                               dados$cough == "Não", "Não", "Sim")

dados$respiratory_symptomatic <- ifelse(dados$flu_syndrome_in_last_30_days == "Sim" |
                                        dados$anosmia == "Sim" |
                                        dados$tiredness == "Sim" |
                                        dados$headache == "Sim" |
                                        dados$nasal_congestion == "Sim" |
                                        dados$runny_nose == "Sim" |
                                        dados$difficulty_breathing == "Sim" |
                                        dados$sore_throat == "Sim" |
                                        dados$body_ache == "Sim" |
                                        dados$fever == "Sim" |
                                        dados$loss_of_smell == "Sim" |
                                        dados$loss_of_taste == "Sim" |
                                        dados$cough == "Sim", "Sim", "Não")




# Criar Nova variável Dias de Sintomas


dados$dias_sintoma <- as.Date(dados$data_da_coleta, "%d/%m/%Y") - as.Date(dados$data_do_1º_sintomas, "%d/%m/%Y")

#Criar novas variáveis derivadas de dias de sintoma: Até 7 dias de sintoma (DSSO_up_to_7_days) e 
#mais de 7 dias (DSSO_higher_than_7_days)

dados <- dados |>
  mutate(dsso_up_to_7_days = case_when
        (dias_sintoma < 8 ~ "Sim",
        TRUE ~ "Não"
        ),
        dsso_higher_than_7_days = case_when
        (dias_sintoma > 7 ~ "Sim",
        TRUE ~ "Não"
        )
        )

dados$dias_sintoma <- as.numeric(dados$dias_sintoma)


# Criando a nova variável tipo_unidade_atendimento
dados <- dados %>%
  mutate(tipo_unidade_atendimento = case_when(
    unidade_de_saude_notificante %in% c(
      "Centro de Controle e Combate ao Coronavírus",
      "Centro de testagem para COVID-19 Gonçalense",
      "Centro de Triagem de COVID-19"
    ) ~ "centro de testagem",
    
    unidade_de_saude_notificante %in% c(
      "CAP 4.0 - CER Barra",
      "Hospital Municipal de Emergência Henrique Sérgio Gregori",
      "RIO DE JANEIRO CAP 2.1 - CER Leblon",
      "SES UPA BANGU",
      "SES UPA CAMPO GRANDE II",
      "SES UPA COPACABANA",
      "SES UPA Ricardo de Albuquerque",
      "SES UPA TAQUARA",
      "SES UPA TIJUCA",
      "UPA Imbariê",
      "UPA1 (Parque Burle)"
    ) ~ "emergência",
    
    TRUE ~ "SMS/CF/outros"
  ))


#Criando Subset com variáveis desejadas-------

#ESTE É U HACKZINHO
#Converte as variaveis de caracteres em factores neste caso considera que as que tiverem até 5 niveis-------
dados <- dados %>%
  mutate_if(function(x)
    is.character(x) && nlevels(factor(x)) < 5, as.factor)

#####cRIA AS VARIAVEIS SELECIONADAS--------
dat_maric_selec <- dados[, c("skin_color",
                             "unidade_de_saude_notificante",
                             "tipo_unidade_atendimento",
                             "sex", 
                             "schooling", 
                             "flu_syndrome_in_last_30_days", 
                             "anosmia", "tiredness", 
                             "headache", 
                             "nasal_congestion", 
                             "conjunctivitis", 
                             "runny_nose", 
                             "diarrhea", 
                             "difficulty_breathing", 
                             "sore_throat", 
                             "body_ache", 
                             "fever", 
                             "loss_of_smell", 
                             "loss_of_taste", 
                             "cough",
                             "cancer", 
                             "diabetes", 
                             "cardiovascular_disease", 
                             "hepatic_disease", 
                             "chronic_kidney_disease", 
                             "chronic_respiratory_disease", 
                             "hipertension", 
                             "hiv", 
                             "another_immunodeficiency", 
                             "overweigth", 
                             "tuberculosis", 
                             "social_isolation", 
                             "igm_result", 
                             "igg_result", 
                             "age", 
                             "sexo_y", 
                             "raca_cor", 
                             "rt_pcr_result_pos", 
                             "anosmia_total", 
                             "symptomatic", 
                             "asymptomatic",
                             "respiratory_symptomatic", 
                             "dias_sintoma", 
                             "dsso_up_to_7_days", 
                             "dsso_higher_than_7_days",
                             "cycle")]


# Tabulação por tipo de unidade de atendimento
dat_maric_selec %>%
  tbl_summary(by = tipo_unidade_atendimento)

dat_maric_selec %>%
  tbl_summary

#glimpse(dat_maric_selec)

## Novo dataframe sem missings de RT_PCR-------no_missing_RT_PCR
no_missing_RT_PCR <- subset(dat_maric_selec, 
                            rt_pcr_result_pos %in% c("Sim", "Não"))



# Visualizar padrões de dados ausentes
#vis_miss(dat_maric_selec)
#vis_miss(no_missing_RT_PCR)
#vis_miss(imputed_data_1)
#vis_miss(dat_rt_pcr)
#vis_miss(dat_no_missing_3)
#vis_miss(imputed_data_3)
#vis_miss(imputed_data_2)
#vis_miss(imputed_data_4)



#Criar data frame sem valores missings para os casos em que a perda é completa
# para sintomas com mais de 85% de misgnes na soma de variaveis de sintomas

variables <- c("anosmia_total",
               "tiredness", 
               "headache", 
               "nasal_congestion", 
               "conjunctivitis", 
               "runny_nose", 
               "diarrhea", 
               "difficulty_breathing", 
               "sore_throat", 
               "body_ache", 
               "fever", 
               "loss_of_taste", 
               "cough"
               )



# Realizar a imputação de dados


# Criação de nova variável com imputação de rt_pcr, denominada rt_pcr_imput no dataframe dat_maric_selec_pcr_imput


# Criar um novo dataframe apenas com a variável rt_pcr_result_pos
dat_rt_pcr <- dat_maric_selec["rt_pcr_result_pos"]

# Impute os dados faltantes na variável rt_pcr_result_pos usando missRanger
imput_pcr_only <- missRanger(dat_rt_pcr)

# Alterar o nome da variável rt_pcr_result_pos para rt_pcr_imput no dataframe imput_pcr_only
imput_pcr_only <- imput_pcr_only %>%
  rename(rt_pcr_imput = rt_pcr_result_pos)

# Adicionar o dataframe imput_pcr_only como uma nova variável chamada rt_pcr_imput no dataframe dat_maric_selec
dat_maric_selec <- dat_maric_selec %>%
  mutate(rt_pcr_imput = imput_pcr_only$rt_pcr_imput)

# Crie o dataframe dat_maric_selec_pcr_imput com a variável rt_pcr_imput
dat_maric_selec_pcr_imput <- dat_maric_selec %>%
  mutate(rt_pcr_imput = imput_pcr_only$rt_pcr_imput)

# Adicionar o dataframe imput_pcr_only como uma nova variável chamada rt_pcr_imput no dataframe dat_maric_selec
dat_maric_selec_pcr_imput <- dat_maric_selec_pcr_imput %>%
  mutate(rt_pcr_imput = imput_pcr_only$rt_pcr_imput)






# dataframe dat_no_missing_2:A partir do dataframe original, selecionar dados 
#com <85% de informações de sintomas missings

dat_no_missing_2 <- dat_maric_selec[rowMeans(is.na(dat_maric_selec[, variables])) <= .99, ]



# dataframe dat_no_missing_3: A partir do dataframe com exclusão de resultados 
#ausentes de rt-pcr, selecionar dados com <85% de informações de sintomas missings

dat_no_missing_3 <- no_missing_RT_PCR[rowMeans(is.na(no_missing_RT_PCR[, variables])) <= .99, ]



# dataframe dat_no_missing_4:A partir do dataframe com pcr imputado, selecionar dados 
#com <85% de informações de sintomas missings

dat_no_missing_4 <- dat_maric_selec_pcr_imput[rowMeans(is.na(dat_maric_selec_pcr_imput[, variables])) <= .99, ]









# Realizar a imputação de dados


imputed_data_1 <- missRanger(dat_maric_selec)

imputed_data_2 <- missRanger(dat_no_missing_2)

imputed_data_3 <- missRanger(dat_no_missing_3)

imputed_data_4 <- missRanger(dat_no_missing_4)



# Visualizar o dataframe com os dados imputados
#dat_no_missing_2  %>%  tbl_summary()
#dat_no_missing_4  %>%  tbl_summary()
#imputed_data_2  %>%  tbl_summary()
#imputed_data_4  %>%  tbl_summary()


#datadist para permitir verificar individualmete as variáveis dos modelos
dd_cc = datadist(imputed_data_3)
options(datadist="dd_cc")


# 1 - Modelo com Imputação + 85% sem missing de sintomas + retirado missing do rt-pcr + interação com FLU
#modelho escolhido (MODELO ESCOLHIDO NA TESE)


f_imput_85_no_miss_flu = lrm( rt_pcr_result_pos  ~  
                   anosmia_total
                   +tiredness
                   +headache
                   +nasal_congestion
                   +conjunctivitis
                   +runny_nose
                   +diarrhea
                   +difficulty_breathing
                   +sore_throat
                   +body_ache
                   +fever
                   +loss_of_taste
                   +cough
                   +age
                   +igg_result*igm_result
                  +flu_syndrome_in_last_30_days
                  , data=imputed_data_3, x=TRUE, y=TRUE)

summary(f_imput_85_no_miss_flu)
f_imput_85_no_miss_flu


plot(anova(f_imput_85_no_miss_flu), what='proportion chisq') # relative importance
plot(Predict(f_imput_85_no_miss_flu, fun=plogis)) # predicted values


plot_model(f_imput_85_no_miss_flu, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")

plot(anova(f_imput_85_no_miss_flu))

# Curva ROC para o modelo f_imput_85_no_miss_flu (rms::lrm)
library(pROC)

# Probabilidades previstas e desfecho binário (1 = "Sim")
pred <- as.numeric(predict(f_imput_85_no_miss_flu, type = "fitted"))
y    <- as.numeric(imputed_data_3$rt_pcr_result_pos == "Sim")

# ROC + AUC
roc_obj <- roc(response = y, predictor = pred, quiet = TRUE, direction = "<")
print(auc(roc_obj))

# Plot
plot(roc_obj, main = sprintf("ROC – AUC = %.3f", as.numeric(auc(roc_obj))))




# 2 - Modelo com Imputação + 85% sem missing de sintomas + retirado missing do rt-pcr + SEM interação com FLU


f_imput_85_no_miss = lrm( rt_pcr_result_pos  ~  
                     anosmia_total
                   +tiredness
                   +headache
                   +nasal_congestion
                   +conjunctivitis
                   +runny_nose
                   +diarrhea
                   +difficulty_breathing
                   +sore_throat
                   +body_ache
                   +fever
                   +loss_of_taste
                   +cough
                   +age
                   +igg_result
                   +igm_result
                   , data=imputed_data_3, x=TRUE, y=TRUE)

summary(f_imput_85_no_miss)
f_imput_85_no_miss
plot(anova(f_imput_85_no_miss), what='proportion chisq') # relative importance
plot(Predict(f_imput_85_no_miss, fun=plogis)) # predicted values

plot_model(f_imput_85_no_miss, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")

plot(anova(f_imput_85_no_miss))



# 3 - Modelo com Imputação + 85% sem missing de sintomas + SEM imteração com FLU

f_imput_85 = lrm( rt_pcr_result_pos  ~  
                        anosmia_total
                      +tiredness
                      +headache
                      +nasal_congestion
                      +conjunctivitis
                      +runny_nose
                      +diarrhea
                      +difficulty_breathing
                      +sore_throat
                      +body_ache
                      +fever
                      +loss_of_taste
                      +cough
                      +age
                      +igg_result
                      +igm_result
                      , data=imputed_data_2, x=TRUE, y=TRUE)

summary(f_imput_85)
f_imput_85
plot(anova(f_imput_85), what='proportion chisq') # relative importance
plot(Predict(f_imput_85, fun=plogis)) # predicted values

plot_model(f_imput_85, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")



# 4 - Modelo com Imputação + 85% sem missing de sintomas + imteração com FLU

f_imput_85_flu = lrm( rt_pcr_result_pos  ~  
                        anosmia_total
                      +tiredness
                      +headache
                      +nasal_congestion
                      +conjunctivitis
                      +runny_nose
                      +diarrhea
                      +difficulty_breathing
                      +sore_throat
                      +body_ache
                      +fever
                      +loss_of_taste
                      +cough
                      +age
                      +igg_result*flu_syndrome_in_last_30_days
                      +igm_result*flu_syndrome_in_last_30_days
                      , data=imputed_data_2, x=TRUE, y=TRUE)

summary(f_imput_85_flu)
f_imput_85_flu
plot(anova(f_imput_85_flu), what='proportion chisq') # relative importance
plot(Predict(f_imput_85_flu, fun=plogis)) # predicted values

plot_model(f_imput_85_flu, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")





# 5 - Modelo com Imputação isolada de pcr + imputação + 85% sem missing de sintomas + retirado missing do rt-pcr + interação com FLU


f_imputpcr_imput_85_no_miss_flu = lrm( rt_pcr_result_pos  ~  
                                anosmia_total
                              +tiredness
                              +headache
                              +nasal_congestion
                              +conjunctivitis
                              +runny_nose
                              +diarrhea
                              +difficulty_breathing
                              +sore_throat
                              +body_ache
                              +fever
                              +loss_of_taste
                              +cough
                              +age
                              +igg_result*flu_syndrome_in_last_30_days
                              +igm_result*flu_syndrome_in_last_30_days
                              , data=imputed_data_4, x=TRUE, y=TRUE)

summary(f_imputpcr_imput_85_no_miss_flu)
f_imputpcr_imput_85_no_miss_flu
plot(anova(f_imputpcr_imput_85_no_miss_flu), what='proportion chisq') # relative importance
plot(Predict(f_imputpcr_imput_85_no_miss_flu, fun=plogis)) # predicted values

plot_model(f_imputpcr_imput_85_no_miss_flu, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")

plot(anova(f_imputpcr_imput_85_no_miss_flu))



# 6 - Modelo com Imputação isolada de pcr + imputação + 85% sem missing de sintomas + retirado missing do rt-pcr + SEM interação com FLU


f_imputpcr_imput_85_no_miss = lrm( rt_pcr_result_pos  ~  
                          anosmia_total
                          +tiredness
                          +headache
                          +nasal_congestion
                          +conjunctivitis
                          +runny_nose
                          +diarrhea
                          +difficulty_breathing
                          +sore_throat
                          +body_ache
                          +fever
                          +loss_of_taste
                          +cough
                          +age
                          , data=imputed_data_4, x=TRUE, y=TRUE)

summary(f_imputpcr_imput_85_no_miss)
f_imputpcr_imput_85_no_miss
plot(anova(f_imputpcr_imput_85_no_miss), what='proportion chisq') # relative importance
plot(Predict(f_imputpcr_imput_85_no_miss, fun=plogis)) # predicted values

plot_model(f_imputpcr_imput_85_no_miss, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")

plot(anova(f_imputpcr_imput_85_no_miss))




#COMPARAÇÃO DOS MODELOS

#TABELA SEM INTERVALO DE CONFIANÇA


tab_model(f_imput_85_no_miss_flu, 
          f_imput_85_no_miss, 
          f_imput_85, 
          f_imput_85_flu, 
          f_imputpcr_imput_85_no_miss_flu, 
          f_imputpcr_imput_85_no_miss, 
          auto.label = FALSE, show.ci = FALSE)



tab_model(f_imput_85_no_miss_flu, 
          f_imput_85_no_miss, 
          f_imput_85, 
          f_imput_85_flu, 
          f_imputpcr_imput_85_no_miss_flu, 
          f_imputpcr_imput_85_no_miss, 
          auto.label = TRUE, show.ci = FALSE)

#TABELA COM INTERVALO DE CONFIANÇA

tab_model(f_imput_85_no_miss_flu, 
          f_imput_85_no_miss, 
          f_imput_85, 
          f_imput_85_flu, 
          f_imputpcr_imput_85_no_miss_flu, 
          f_imputpcr_imput_85_no_miss, 
          auto.label = TRUE, show.ci = TRUE)







# GERAR NOVA COLUNA DE PROBABILIDADE DE DESFECHO POR PACIENTE

# Calcule as probabilidades previstas para cada indivíduo no seu dataframe
imputed_data_3$probabilidade <- predict(f_imput_85_no_miss_flu, type = "fitted")

# Agora, imputed_data_3 terá uma nova coluna chamada 'probabilidade' com as probabilidades previstas

# novo modelo incluindo coluna de probabilidade

f_imput_85_no_miss_flu_probabilidade = lrm( rt_pcr_result_pos  ~  
                              +probabilidade
                              +igg_result*igm_result
                              # +igm_result*flu_syndrome_in_last_30_days
                              , data=imputed_data_3, x=TRUE, y=TRUE)

summary(f_imput_85_no_miss_flu_probabilidade)
f_imput_85_no_miss_flu_probabilidade
plot(anova(f_imput_85_no_miss_flu_probabilidade), what='proportion chisq') # relative importance
plot(Predict(f_imput_85_no_miss_flu_probabilidade, fun=plogis)) # predicted values

plot_model(f_imput_85_no_miss_flu_probabilidade, sort.est = TRUE, vline.color = "black" , show.values = TRUE, value.offset = .3) +
  theme_classic() +
  labs(title="Regression model for positive PCR risk")

plot(anova(f_imput_85_no_miss_flu_probabilidade))



#TABELA COM INTERVALO DE CONFIANÇA

tab_model(f_imput_85_no_miss_flu, 
          f_imput_85_no_miss, 
          f_imput_85, 
          f_imput_85_flu, 
          f_imputpcr_imput_85_no_miss_flu, 
          f_imputpcr_imput_85_no_miss,
          f_imput_85_no_miss_flu_probabilidade,
          auto.label = TRUE, show.ci = TRUE)



#################################################################################################

# CRIAÇÃO DE MODELO ENTRE DIAS DE SINTOMAS E RESULTADO POSITIVO DE RT-PCR

# Excluir observações com dias_sintoma negativos ou maiores que 50
dat_maric_selec <- dat_maric_selec[dat_maric_selec$dias_sintoma >= 0 & dat_maric_selec$dias_sintoma <= 50, ]

# Ajustar o modelo de regressão logística com o dataset filtrado
modelo <- glm(rt_pcr_result_pos ~ dias_sintoma, data = dat_maric_selec, family = binomial)

# Gerar as probabilidades previstas
dat_maric_selec$probabilidade_rt_pcr_positivo <- predict(modelo, newdata = dat_maric_selec, type = "response")

# Criar o gráfico
ggplot(dat_maric_selec, aes(x = dias_sintoma, y = probabilidade_rt_pcr_positivo)) +
  geom_point(aes(color = rt_pcr_result_pos), alpha = 0.5) + # Pontos coloridos pelo resultado do teste
  geom_smooth(method = "glm", method.args = list(family = "binomial"), se = FALSE, color = "blue") + # Linha de regressão logística
  labs(title = "Relação entre Dias de Sintoma e Probabilidade de Teste RT-PCR Positivo",
       x = "Dias de Sintoma",
       y = "Probabilidade de Teste Positivo",
       color = "Resultado RT-PCR") +
  theme_minimal()









# Carregar o pacote ggplot2
library(ggplot2)

# Excluir observações com dias_sintoma negativos ou maiores que 50
dat_maric_selec <- dat_maric_selec[dat_maric_selec$dias_sintoma >= 0 & dat_maric_selec$dias_sintoma <= 50, ]

# Ajustar o modelo de regressão logística com o dataset filtrado
modelo <- glm(rt_pcr_result_pos ~ dias_sintoma, data = dat_maric_selec, family = binomial)

# Gerar as probabilidades previstas
dat_maric_selec$probabilidade_rt_pcr_positivo <- predict(modelo, newdata = dat_maric_selec, type = "response")

# Criar o gráfico
ggplot(dat_maric_selec, aes(x = dias_sintoma, y = probabilidade_rt_pcr_positivo)) +
  geom_point(aes(color = rt_pcr_result_pos), alpha = 0.7) + # Pontos coloridos pelo resultado do teste
  geom_smooth(method = "glm", method.args = list(family = "binomial"), se = FALSE, color = "blue") + # Linha de regressão logística
  labs(title = "Relação entre Dias de Sintoma e Probabilidade de Teste RT-PCR Positivo",
       x = "Dias de Sintoma",
       y = "Probabilidade de Teste Positivo",
       color = "Resultado RT-PCR") +
  scale_color_manual(values = c("Não" = "red", "Sim" = "green")) + # Definindo as cores para os resultados
  theme_minimal()




































#############################################################################################

# RAINPLOT PARA DISTRIBUIÇÃO DE RESULTADOS POR IDADE

# 1- RAINPLOT PARA DISTRIBUIÇÃO DE RT-PCR POSITIVO POR IDADE ( CASOS INCIDENTES - INCIDÊNCIA )
# feito com exclusão dos missings para os testes

# Carregar a biblioteca ggplot2
#library(ggplot2)

# Filtrar os elementos com resultado "Sim" em rt_pcr_result_pos e sem valores missing para rt_pcr_result_pos
incidentes <- dat_maric_selec[dat_maric_selec$rt_pcr_result_pos == "Sim" & !is.na(dat_maric_selec$rt_pcr_result_pos), ]

# Criar o rainplot
ggplot(incidentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR",
       x = "Idade",
       y = "Densidade")


# Calcular a média, mediana e moda da idade
media <- mean(incidentes$age, na.rm = TRUE)
mediana <- median(incidentes$age, na.rm = TRUE)
moda <- stats::mode(incidentes$age)

# Criar o rainplot com média e mediana
ggplot(incidentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  geom_vline(xintercept = media, color = "blue", linetype = "dashed", size = 0.8) +
  geom_vline(xintercept = mediana, color = "red", linetype = "dashed", size = 0.8) +
  annotate("text", x = media, y = 0.04, label = paste("Média:", round(media, 2)), vjust = -0.5, color = "blue") +
  annotate("text", x = mediana, y = 0.02, label = paste("Mediana:", round(mediana, 2)), vjust = -0.5, color = "red") +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR",
       x = "Idade",
       y = "Densidade")





# 2- RAINPLOT PARA DISTRIBUIÇÃO DE IGM/IGG POSITIVOS E PCR NEGATIVO POR IDADE ( CASOS PREVALENTES - PREVALÊNCIA )


# Filtrar os elementos com resultado "Não" em rt_pcr_result_pos e "Positivo" em igm_result ou igg_result
prevalentes <- dat_maric_selec[dat_maric_selec$rt_pcr_result_pos == "Não" & 
                                   (dat_maric_selec$igm_result == "Positivo" | dat_maric_selec$igg_result == "Positivo") &
                                   !is.na(dat_maric_selec$rt_pcr_result_pos) & 
                                   !is.na(dat_maric_selec$igm_result) &
                                   !is.na(dat_maric_selec$igg_result), ]

# Criar o rainplot
ggplot(prevalentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Não' em RT-PCR e Resultado 'Positivo' em IgM ou IgG",
       x = "Idade",
       y = "Densidade")




# Calcular a média, mediana e moda da idade
media <- mean(prevalentes$age, na.rm = TRUE)
mediana <- median(prevalentes$age, na.rm = TRUE)
moda <- stats::mode(prevalentes$age)

# Criar o rainplot com média e mediana
ggplot(prevalentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  geom_vline(xintercept = media, color = "blue", linetype = "dashed", size = 0.8) +
  geom_vline(xintercept = mediana, color = "red", linetype = "dashed", size = 0.8) +
  annotate("text", x = media, y = 0.04, label = paste("Média:", round(media, 2)), vjust = -0.5, color = "blue") +
  annotate("text", x = mediana, y = 0.02, label = paste("Mediana:", round(mediana, 2)), vjust = -0.5, color = "red") +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Não' em RT-PCR e Resultado 'Positivo' em IgM ou IgG",
       x = "Idade",
       y = "Densidade")





# 3- RAINPLOT PARA DISTRIBUIÇÃO DE IGG POSITIVOS E PCR POSITIVO POR IDADE ( CASOS REINCIDENTES - REINCIDÊNCIA )


# Filtrar os elementos com resultado "Sim" em rt_pcr_result_pos e resultado "Positivo" em igg_result
reincidente <- dat_maric_selec[dat_maric_selec$rt_pcr_result_pos == "Sim" & 
                                 (dat_maric_selec$igg_result == "Positivo") &
                                 !is.na(dat_maric_selec$rt_pcr_result_pos) & 
                                 !is.na(dat_maric_selec$igg_result), ]

# Criar o rainplot
ggplot(reincidente, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR e Resultado 'Positivo' em IgG",
       x = "Idade",
       y = "Densidade")


# Calcular a média, mediana e moda da idade
media <- mean(reincidente$age, na.rm = TRUE)
mediana <- median(reincidente$age, na.rm = TRUE)
moda <- stats::mode(reincidente$age)

# Criar o rainplot
ggplot(reincidente, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  geom_vline(xintercept = media, color = "blue", linetype = "dashed", size = 0.8) +
  geom_vline(xintercept = mediana, color = "red", linetype = "dashed", size = 0.8) +
  annotate("text", x = media, y = 0.04, label = paste("Média:", round(media, 2)), vjust = -0.5, color = "blue") +
  annotate("text", x = mediana, y = 0.02, label = paste("Mediana:", round(mediana, 2)), vjust = -0.5, color = "red") +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR e Resultado 'Positivo' em IgG",
       x = "Idade",
       y = "Densidade")









#CRIAÇÃO DE TABELA E GRAFICO DE VEEN PARA DISTRIBUIÇÃO E INTERSEÇÃO DE RESULTADOS

library(VennDiagram)

# Remover valores ausentes das variáveis de interesse
library(dplyr)
library(VennDiagram)
library(ggplot2)
library(gt)
library(purrr)
library(grid)

# Function to remove NA values and count observations
count_observations <- function(data, var) {
  data %>%
    filter(!is.na(.data[[var]])) %>%
    summarise(count = sum(.data[[var]] == "Positivo" | .data[[var]] == "Sim")) %>%
    pull(count)
}

# Function to process each cycle
process_cycle <- function(cycle_value, data) {
  # Filter data for the specific cycle and remove NAs
  cycle_data <- data %>%
    filter(cycle == cycle_value, 
           !is.na(rt_pcr_result_pos), 
           !is.na(igm_result), 
           !is.na(igg_result))
  
  # Count observations for each variable
  rt_pcr_pos <- count_observations(cycle_data, "rt_pcr_result_pos")
  igm_pos <- count_observations(cycle_data, "igm_result")
  igg_pos <- count_observations(cycle_data, "igg_result")
  
  # Calculate intersections
  rt_pcr_igm <- sum(cycle_data$rt_pcr_result_pos == "Sim" & cycle_data$igm_result == "Positivo")
  rt_pcr_igg <- sum(cycle_data$rt_pcr_result_pos == "Sim" & cycle_data$igg_result == "Positivo")
  igm_igg <- sum(cycle_data$igm_result == "Positivo" & cycle_data$igg_result == "Positivo")
  rt_pcr_igm_igg <- sum(cycle_data$rt_pcr_result_pos == "Sim" & cycle_data$igm_result == "Positivo" & cycle_data$igg_result == "Positivo")
  
  # Create Venn diagram
  venn.plot <- venn.diagram(
    x = list(RT_PCR = rt_pcr_pos,
             IgM = igm_pos,
             IgG = igg_pos),
    category.names = c("RT-PCR", "IgM", "IgG"),
    filename = NULL,
    fill = c("blue", "green", "red"),
    alpha = 0.5,
    cex = 0.8,
    category.cex = 0.8,
    cat.col = c("blue", "green", "red")
  )
  
  
  # Diagrama feito manualmente
  grid.newpage()
  draw.triple.venn(area1 = 948, area2 = 637, area3 = 758, n12 = 165, n23 = 405, n13 = 123, 
                   n123 = 83, category = c("RT-PCR", "IgM", "IgG"), lty = "blank", 
                   fill = c("skyblue", "pink1", "mediumorchid"))
  
  
  # Plot the Venn diagram
  grid.newpage()
  grid.draw(venn.plot)
  
  # Create the dataframe with the Venn data
  venn_data <- data.frame(
    Categoria = c("RT-PCR", "IgM", "IgG", "RT-PCR & IgM", "RT-PCR & IgG", "IgM & IgG", "RT-PCR & IgM & IgG"),
    Contagem = c(rt_pcr_pos, igm_pos, igg_pos, rt_pcr_igm, rt_pcr_igg, igm_igg, rt_pcr_igm_igg)
  )
  
  # Create the gt table
  venn_table <- gt(venn_data) %>%
    tab_header(
      title = paste("Interseção entre os elementos das variáveis RT-PCR, IgM e IgG - Cycle", cycle_value)
    )
  
  # Print the table
  print(venn_table)
  
  return(cycle_data)
}

# Apply the function to each cycle from 1 to 6
results <- map(1:6, ~process_cycle(.x, dat_maric_selec))

# Assuming Graph_venn is an existing dataframe or to be created
Graph_venn <- data.frame(
  Delta_Tempo = c("0 a 1 semana", "1 a 2 semanas", "2 a 3 semanas", "2 a 3 semanas", "1 a 2 semanas", "2 a 3 semanas", "3 a 4 semanas"),
  Numero_Pacientes = c(743, 82, 40, 83, 150, 322, 313),
  Tipo_Teste = c("RT-PCR", "RT-PCR e IgM", "RT-PCR e IgG", "RT-PCR, IgM e IgG", "IgM", "IgM e IgG", "IgG")
)

# Create the bar plot
ggplot(Graph_venn, aes(x = Delta_Tempo, y = Numero_Pacientes, fill = Tipo_Teste)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  labs(title = "Número de Pacientes por Delta T de Diagnóstico",
       x = "Delta T (tempo)",
       y = "Número de Pacientes") +
  scale_fill_brewer(palette = "Set1") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
















##################################################################################################


# Carregando o pacote necessário
library(janitor)

# Criação da variável 'cronologia_de_resultados' com base combinada nos testes RT-PCR, IgM e IgG
# A ordem reflete uma sequência cronológica da infecção

dat_maric_selec <- dat_maric_selec %>%
  mutate(
    cronologia_de_resultados = case_when(
      rt_pcr_result_pos == "Sim" & igm_result == "Negativo" & igg_result == "Negativo" ~ 
        "1 - Infecção recente (RT-PCR isolado)",
      
      rt_pcr_result_pos == "Sim" & igm_result == "Positivo" & igg_result == "Negativo" ~ 
        "2 - Infecção aguda (RT-PCR + IgM)",
      
      rt_pcr_result_pos == "Sim" & igm_result == "Positivo" & igg_result == "Positivo" ~ 
        "3 - Infecção em transição (RT-PCR + IgM + IgG)",
      
      rt_pcr_result_pos == "Sim" & igm_result == "Negativo" & igg_result == "Positivo" ~ 
        "4 - Nova infecção com IgG positivo",
      
      rt_pcr_result_pos == "Não" & igm_result == "Positivo" & igg_result == "Negativo" ~ 
        "5 - IgM isolado (possível infecção recente passada)",
      
      rt_pcr_result_pos == "Não" & igm_result == "Positivo" & igg_result == "Positivo" ~ 
        "6 - Resolução da infecção (IgM + IgG)",
      
      rt_pcr_result_pos == "Não" & igm_result == "Negativo" & igg_result == "Positivo" ~ 
        "7 - Infecção passada (IgG isolado)",
      
      rt_pcr_result_pos == "Não" & igm_result == "Negativo" & igg_result == "Negativo" ~ 
        "8 - Sem evidência de infecção"
    )
  )

# Exibição das proporções da nova variável categórica criada
dat_maric_selec %>%
  tabyl(cronologia_de_resultados) %>%
  adorn_pct_formatting(digits = 1)



# Carregando os pacotes necessários
library(ggplot2)
library(dplyr)
library(forcats)

# Definindo a ordem cronológica desejada como fator
ordem_cronologica <- c(
  "1 - Infecção recente (RT-PCR isolado)",
  "2 - Infecção aguda (RT-PCR + IgM)",
  "3 - Infecção em transição (RT-PCR + IgM + IgG)",
  "4 - Nova infecção com IgG positivo",
  "5 - IgM isolado (possível infecção recente passada)",
  "6 - Resolução da infecção (IgM + IgG)",
  "7 - Infecção passada (IgG isolado)",
  "8 - Sem evidência de infecção"
)

# Criando o gráfico com ordem cronológica
dat_maric_selec %>%
  filter(!is.na(cronologia_de_resultados)) %>%
  mutate(cronologia_de_resultados = factor(cronologia_de_resultados, levels = ordem_cronologica)) %>%
  count(cronologia_de_resultados) %>%
  mutate(proporcao = n / sum(n)) %>%
  ggplot(aes(x = cronologia_de_resultados, y = proporcao)) +
  geom_col(fill = "#2E86AB") +
  geom_text(aes(label = scales::percent(proporcao, accuracy = 0.1)), 
            vjust = -0.5, size = 3.5) +
  labs(
    title = "Distribuição Cronológica dos Resultados Sorológicos e RT-PCR",
    x = "Classificação Cronológica",
    y = "Proporção",
    caption = "Base: dat_maric_selec (sem NA)"
  ) +
  scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
  theme_minimal(base_size = 12) +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))

















































































##############################################################################

#CRIAÇÃO DE TABELA E GRAFICO DE VEEN PARA DISTRIBUIÇÃO E INTERSEÇÃO DE RESULTADOS

#library(VennDiagram)

# Remover valores ausentes das variáveis de interesse
dat_maric_selec_clean <- dat_maric_selec[!is.na(dat_maric_selec$rt_pcr_result_pos) & 
                                           !is.na(dat_maric_selec$igm_result) &
                                           !is.na(dat_maric_selec$igg_result), ]

# Contar o número de observações em cada categoria
rt_pcr_pos <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim")
igm_pos <- sum(dat_maric_selec_clean$igm_result == "Positivo")
igg_pos <- sum(dat_maric_selec_clean$igg_result == "Positivo")

# Calcular a interseção entre as variáveis
rt_pcr_igm <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo")
rt_pcr_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igg_result == "Positivo")
igm_igg <- sum(dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")
rt_pcr_igm_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(RT_PCR = rt_pcr_pos,
           IgM = igm_pos,
           IgG = igg_pos),
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plotar o diagrama de Venn
grid.newpage()
grid.draw(venn.plot)

# Diagrama feito manualmente
grid.newpage()
draw.triple.venn(area1 = 948, area2 = 637, area3 = 758, n12 = 165, n23 = 405, n13 = 123, 
                 n123 = 83, category = c("RT-PCR", "IgM", "IgG"), lty = "blank", 
                 fill = c("skyblue", "pink1", "mediumorchid"))

# Criar o dataframe com os dados
Graph_venn <- Graph.venn(
  Delta_Tempo = c("0 a 1 semana", "1 a 2 semanas", "2 a 3 semanas", "2 a 3 semanas", "1 a 2 semanas", "2 a 3 semanas", "3 a 4 semanas"),
  Numero_Pacientes = c(743, 82, 40, 83, 150, 322, 313),
  Tipo_Teste = c("RT-PCR", "RT-PCR e IgM", "RT-PCR e IgG", "RT-PCR, IgM e IgG", "IgM", "IgM e IgG", "IgG")
)

# Criar o gráfico de barras
ggplot(data, aes(x = Delta_Tempo, y = Numero_Pacientes, fill = Tipo_Teste)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  labs(title = "Número de Pacientes por Delta T de Diagnóstico",
       x = "Delta T (tempo)",
       y = "Número de Pacientes") +
  scale_fill_brewer(palette = "Set1") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


#library(gt)

# Criar um dataframe com os resultados
venn_data <- data.frame(
  Categoria = c("RT-PCR", "IgM", "IgG", "RT-PCR & IgM", "RT-PCR & IgG", "IgM & IgG", "RT-PCR & IgM & IgG"),
  Contagem = c(rt_pcr_pos, igm_pos, igg_pos, rt_pcr_igm, rt_pcr_igg, igm_igg, rt_pcr_igm_igg)
)

# Criar a tabela usando gt
venn_table <- gt(venn_data) %>%
  tab_header(
    title = "Interseção entre os elementos das variáveis RT-PCR, IgM e IgG"
  )

# Exibir a tabela
venn_table




















# Load the VennDiagram library
#library(VennDiagram)

# Remover valores ausentes das variáveis de interesse
dat_maric_selec_clean <- dat_maric_selec[!is.na(dat_maric_selec$rt_pcr_result_pos) & 
                                           !is.na(dat_maric_selec$igm_result) &
                                           !is.na(dat_maric_selec$igg_result), ]

# Contar o número de observações em cada categoria
rt_pcr_pos <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim")
igm_pos <- sum(dat_maric_selec_clean$igm_result == "Positivo")
igg_pos <- sum(dat_maric_selec_clean$igg_result == "Positivo")

# Calcular a interseção entre as variáveis
rt_pcr_igm <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo")
rt_pcr_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igg_result == "Positivo")
igm_igg <- sum(dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")
rt_pcr_igm_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(RT_PCR = rt_pcr_pos,
           IgM = igm_pos,
           IgG = igg_pos,
           RT_PCR_IgM = rt_pcr_igm,
           RT_PCR_IgG = rt_pcr_igg,
           IgM_IgG = igm_igg,
           RT_PCR_IgM_IgG = rt_pcr_igm_igg),
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red", "purple", "orange", "yellow", "pink"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plotar o diagrama de Venn
grid.newpage()
grid.draw(venn.plot)







# Check the counts and intersections
print(rt_pcr_pos)
print(igm_pos)
print(igg_pos)
print(rt_pcr_igm)
print(rt_pcr_igg)
print(igm_igg)
print(rt_pcr_igm_igg)


library(VennDiagram)

# Define counts and intersections
counts <- c(
  RT_PCR = 948,
  IgM = 637,
  IgG = 758,
  RT_PCR_IgM = 165,
  RT_PCR_IgG = 123,
  IgM_IgG = 405,
  RT_PCR_IgM_IgG = 83
)

# Create the diagram
venn.plot <- venn.diagram(
  x = counts,
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red", "purple", "orange", "yellow", "pink"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plot the diagram
grid.newpage()
grid.draw(venn.plot)

print(counts)


# Load the library
library(VennDiagram)

# Create the diagram
venn.plot <- venn.diagram(
  x = counts,
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red", "purple", "orange", "yellow", "pink"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plot the diagram
grid.newpage()
grid.draw(venn.plot)


















grid.newpage()
draw.triple.venn(area1 = 948, area2 = 637, area3 = 758, n12 = 165, n23 = 405, n13 = 123, 
                 n123 = 83, category = c("RT-PCR", "IgM", "IgG"), lty = "blank", 
                 fill = c("skyblue", "pink1", "mediumorchid"))







library(VennDiagram)

# Definir os números de elementos para cada categoria
rt_pcr <- 948
igm <- 637
igg <- 758
rt_pcr_igm <- 165
rt_pcr_igg <- 123
igm_igg <- 405
rt_pcr_igm_igg <- 83

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(
    RT_PCR = rt_pcr,
    IgM = igm,
    IgG = igg,
    RT_PCR_IgM = rt_pcr_igm,
    RT_PCR_IgG = rt_pcr_igg,
    IgM_IgG = igm_igg,
    RT_PCR_IgM_IgG = rt_pcr_igm_igg
  ),
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red", "purple", "orange", "yellow", "pink"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plotar o diagrama de Venn
grid.draw(venn.plot)












# Carregar a biblioteca ggplot2
library(ggplot2)

# Filtrar os elementos com resultado "Sim" em rt_pcr_result_pos e sem valores missing para rt_pcr_result_pos
incidentes <- dat_maric_selec[dat_maric_selec$rt_pcr_result_pos == "Sim" & !is.na(dat_maric_selec$rt_pcr_result_pos), ]

# Calcular a média, mediana e moda da idade
media <- mean(incidentes$age, na.rm = TRUE)
mediana <- median(incidentes$age, na.rm = TRUE)
moda <- stats::mode(incidentes$age)

# Criar o rainplot
ggplot(incidentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  geom_vline(xintercept = media, color = "blue", linetype = "dashed", size = 0.4) +
  geom_vline(xintercept = mediana, color = "red", linetype = "dashed", size = 0.4) +
  annotate("text", x = media, y = 0.02, label = paste("Média:", round(media, 2)), vjust = -0.8, color = "blue") +
  annotate("text", x = mediana, y = 0.01, label = paste("Mediana:", round(mediana, 2)), vjust = -0.8, color = "red") +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR",
       x = "Idade",
       y = "Densidade")





# Carregar a biblioteca ggplot2
library(ggplot2)

# Filtrar os elementos com resultado "Sim" em rt_pcr_result_pos e sem valores missing para rt_pcr_result_pos
incidentes <- dat_maric_selec[dat_maric_selec$rt_pcr_result_pos == "Sim" & !is.na(dat_maric_selec$rt_pcr_result_pos), ]

# Calcular a média, mediana e moda da idade
media <- mean(incidentes$age, na.rm = TRUE)
mediana <- median(incidentes$age, na.rm = TRUE)
moda <- stats::mode(incidentes$age)

# Criar o rainplot
ggplot(incidentes, aes(x = age)) +
  geom_rug(sides = "b") +
  geom_density() +
  geom_vline(xintercept = media, color = "blue", linetype = "dashed", size = 0.8) +
  geom_vline(xintercept = mediana, color = "red", linetype = "dashed", size = 0.8) +
  annotate("text", x = media, y = 0.04, label = paste("Média:", round(media, 2)), vjust = -0.5, color = "blue") +
  annotate("text", x = mediana, y = 0.02, label = paste("Mediana:", round(mediana, 2)), vjust = -0.5, color = "red") +
  labs(title = "Distribuição de Idade dos Elementos com Resultado 'Sim' em RT-PCR",
       x = "Idade",
       y = "Densidade")






































# ECLUINDO MISSINGS APENAS DE RT-PCR

library(VennDiagram)

# Remover valores ausentes apenas na variável rt_pcr_result_pos
dat_maric_selec_clean <- dat_maric_selec[!is.na(dat_maric_selec$rt_pcr_result_pos), ]

# Contar o número de observações em cada categoria
rt_pcr_pos <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim")
igm_pos <- sum(dat_maric_selec_clean$igm_result == "Positivo")
igg_pos <- sum(dat_maric_selec_clean$igg_result == "Positivo")

# Calcular a interseção entre as variáveis
rt_pcr_igm <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo")
rt_pcr_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igg_result == "Positivo")
igm_igg <- sum(dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")
rt_pcr_igm_igg <- sum(dat_maric_selec_clean$rt_pcr_result_pos == "Sim" & dat_maric_selec_clean$igm_result == "Positivo" & dat_maric_selec_clean$igg_result == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(RT_PCR = rt_pcr_pos,
           IgM = igm_pos,
           IgG = igg_pos),
  category.names = c("RT-PCR", "IgM", "IgG"),
  filename = NULL,
  fill = c("blue", "green", "red"),
  alpha = 0.5,
  cex = 0.8,
  category.cex = 0.8,
  cat.col = c("blue", "green", "red")
)

# Plotar o diagrama de Venn
grid.draw(venn.plot)


library(gt)

# Criar um dataframe com os resultados
venn_data <- data.frame(
  Categoria = c("RT-PCR", "IgM", "IgG", "RT-PCR & IgM", "RT-PCR & IgG", "IgM & IgG", "RT-PCR & IgM & IgG"),
  Contagem = c(rt_pcr_pos, igm_pos, igg_pos, rt_pcr_igm, rt_pcr_igg, igm_igg, rt_pcr_igm_igg)
)

# Criar a tabela usando gt
venn_table <- gt(venn_data) %>%
  tab_header(
    title = "Interseção entre os elementos das variáveis RT-PCR, IgM e IgG"
  )

# Exibir a tabela
venn_table
























# Carregue a biblioteca necessária (se ainda não estiver carregada)
library(dplyr)

# Ajuste o modelo de regressão logística com 5 variáveis ao seu dataframe
seu_modelo <- glm(y ~ x1 + x2 + x3 + x4 + x5, data = seu_dataframe, family = "binomial")

# Calcule as probabilidades previstas para cada indivíduo
seu_dataframe$probabilidade <- predict(seu_modelo, type = "response")

# Agora seu_dataframe terá uma nova coluna chamada 'probabilidade' com as probabilidades previstas para cada indivíduo





















plot(anova(m0))


#Compara os Modelos:
library(sjPlot)
library(sjmisc)
library(sjlabelled)

tab_model(f_no_imput_pcr_inter, f_no_imput_pcr_no_inter,
          auto.label = FALSE, show.ci = FALSE)

tab_model(f_no_imput_pcr_inter, f_no_imput_pcr_no_inter, f_imput_pcr_inter, f_tot_pcr_inter, f_imputpcr_imput_85_no_miss_flu, f_imputpcr_imput_85_no_miss
          auto.label = FALSE, show.ci = FALSE)



library(haven)
write_sav(imputed_data_3, "imputed_data_3.sav")




library(zoo)

# Imputar a variável "rt_pcr_result_pos" usando o método "hot deck"
dat_maric_selec$rt_pcr_result_pos <- na.aggregate(dat_maric_selec$rt_pcr_result_pos, FUN = "hd")




tab_model(
  f_imput_85_no_miss_flu, 
  f_imput_85_no_miss, 
  f_imput_85, 
  f_imput_85_flu, 
  f_imputpcr_imput_85_no_miss_flu, 
  f_imputpcr_imput_85_no_miss, 
  auto.label = TRUE, 
  show.ci = FALSE,
  pred.labels = c(
    "f_imput_85_no_miss_flu" = "Rótulo Modelo 1",
    "f_imput_85_no_miss" = "Rótulo Modelo 2",
    "f_imput_85" = "Rótulo Modelo 3",
    "f_imput_85_flu" = "Rótulo Modelo 4",
    "f_imputpcr_imput_85_no_miss_flu" = "Rótulo Modelo 5",
    "f_imputpcr_imput_85_no_miss" = "Rótulo Modelo 6"
  ),
  dv.labels = c(
    "SuaVariavelDependente" = "Rótulo da Variável Dependente"
  )
)












# Crie uma nova variável chamada resultado_combinado
dat_maric_selec$resultado_combinado <- ifelse(dat_maric_selec$igg_result == "Positivo" & dat_maric_selec$igm_result == "Positivo", "Positivo", "Negativo")


dat_maric_selec  %>%  tbl_summary(resultado_combinado)

library(dplyr)

# Criar uma nova variável combinando igg_result e igm_result
dat_maric_selec <- dat_maric_selec %>%
  mutate(resultado_combinado = ifelse(igg_result == "Positivo" | igm_result == "Positivo", "Positivo", "Negativo"))

library(dplyr)

# Criar uma nova variável combinando igg_result, rt_pcr_result_pos e igm_result
dat_maric_selec <- dat_maric_selec %>%
  mutate(resultado_combinado = ifelse(
    is.na(igg_result) | is.na(rt_pcr_result_pos) | is.na(igm_result), 
    "Negativo", 
    "Positivo"
  ))



# Instale e carregue a biblioteca VennDiagram
install.packages("VennDiagram")
library(VennDiagram)

# Remova os valores NA do conjunto de dados
dat_maric_selec_clean <- na.omit(dat_maric_selec)

# Defina os conjuntos para cada variável
igg <- ifelse(dat_maric_selec_clean$igg_result == "Positivo", 1, 0)
rt_pcr <- ifelse(dat_maric_selec_clean$rt_pcr_result_pos == "Sim", 1, 0)
igm <- ifelse(dat_maric_selec_clean$igm_result == "Positivo", 1, 0)

# Crie o diagrama de Venn
venn.plot <- venn.diagram(
  x = list("IgG" = igg, "RT-PCR" = rt_pcr, "IgM" = igm),
  category.names = c("IgG", "RT-PCR", "IgM"),
  filename = NULL
)

# Exiba o diagrama de Venn
grid.draw(venn.plot)








# Carregar a biblioteca necessária
library(VennDiagram)

# Remover os valores NA do conjunto de dados
dat_maric_selec_clean <- na.omit(dat_maric_selec)

# Filtrar os dados para incluir apenas resultados positivos ou "Sim"
filtered_data <- subset(dat_maric_selec_clean, 
                        igg_result == "Positivo" | 
                          igm_result == "Positivo" | 
                          rt_pcr_result_pos == "Sim")

# Criar os conjuntos para cada variável
igg <- filtered_data$igg_result == "Positivo"
rt_pcr <- filtered_data$rt_pcr_result_pos == "Sim"
igm <- filtered_data$igm_result == "Positivo"

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list("IgG" = igg, "RT-PCR" = rt_pcr, "IgM" = igm),
  category.names = c("IgG", "RT-PCR", "IgM"),
  filename = NULL
)

# Exibir o diagrama de Venn

grid.draw(venn.plot)



# Carregar a biblioteca necessária
library(VennDiagram)

# Remover os valores NA do conjunto de dados
dat_maric_selec_clean <- na.omit(dat_maric_selec)

# Filtrar os dados para incluir apenas resultados positivos ou "Sim"
filtered_data <- subset(dat_maric_selec_clean, 
                        igg_result == "Positivo" | 
                          igm_result == "Positivo" | 
                          rt_pcr_result_pos == "Sim")

# Contar o número de observações em cada conjunto
igg_only_count <- sum(filtered_data$igg_result == "Positivo" & 
                        filtered_data$igm_result != "Positivo" &
                        filtered_data$rt_pcr_result_pos != "Sim")

rt_pcr_only_count <- sum(filtered_data$rt_pcr_result_pos == "Sim" & 
                           filtered_data$igg_result != "Positivo" &
                           filtered_data$igm_result != "Positivo")

igm_only_count <- sum(filtered_data$igm_result == "Positivo" & 
                        filtered_data$igg_result != "Positivo" &
                        filtered_data$rt_pcr_result_pos != "Sim")

igm_igg_count <- sum(filtered_data$igm_result == "Positivo" & 
                       filtered_data$igg_result == "Positivo" &
                       filtered_data$rt_pcr_result_pos != "Sim")

igg_rt_pcr_count <- sum(filtered_data$igg_result == "Positivo" & 
                          filtered_data$rt_pcr_result_pos == "Sim" &
                          filtered_data$igm_result != "Positivo")

igm_rt_pcr_count <- sum(filtered_data$igm_result == "Positivo" & 
                          filtered_data$rt_pcr_result_pos == "Sim" &
                          filtered_data$igg_result != "Positivo")

all_three_count <- sum(filtered_data$igg_result == "Positivo" & 
                         filtered_data$igm_result == "Positivo" &
                         filtered_data$rt_pcr_result_pos == "Sim")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = igg_only_count, 
           RT_PCR = rt_pcr_only_count, 
           IgM = igm_only_count, 
           IgG_IgM = igm_igg_count, 
           IgG_RT_PCR = igg_rt_pcr_count, 
           IgM_RT_PCR = igm_rt_pcr_count, 
           All_Three = all_three_count),
  category.names = c("IgG", "RT-PCR", "IgM"),
  filename = NULL
)

# Exibir o diagrama de Venn com os números
grid.draw(venn.plot)








# Carregar a biblioteca necessária
library(VennDiagram)

# Remover os valores NA do conjunto de dados
dat_maric_selec_clean <- na.omit(dat_maric_selec)

# Filtrar os dados para incluir apenas resultados positivos ou "Sim"
filtered_data <- subset(dat_maric_selec_clean, 
                        igg_result == "Positivo" | 
                          igm_result == "Positivo" | 
                          rt_pcr_result_pos == "Sim")

# Contar o número de observações em cada conjunto
igg_count <- sum(filtered_data$igg_result == "Positivo")
igm_count <- sum(filtered_data$igm_result == "Positivo")
rt_pcr_count <- sum(filtered_data$rt_pcr_result_pos == "Sim")
igg_igm_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$igm_result == "Positivo")
igg_rt_pcr_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")
igm_rt_pcr_count <- sum(filtered_data$igm_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")
all_three_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$igm_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = igg_count, 
           IgM = igm_count, 
           RT_PCR = rt_pcr_count),
  category.names = c("IgG", "IgM", "RT-PCR"),
  filename = NULL
)

# Exibir o diagrama de Venn com os números
grid.draw(venn.plot)




















# Carregar a biblioteca necessária
library(VennDiagram)

# Remover os valores NA do conjunto de dados
dat_maric_selec_clean <- na.omit(dat_maric_selec)

# Filtrar os dados para incluir apenas resultados positivos ou "Sim"
filtered_data <- subset(dat_maric_selec_clean, 
                        igg_result == "Positivo" | 
                          igm_result == "Positivo" | 
                          rt_pcr_result_pos == "Sim")

# Contar o número de observações em cada conjunto
igg_count <- sum(filtered_data$igg_result == "Positivo")
igm_count <- sum(filtered_data$igm_result == "Positivo")
rt_pcr_count <- sum(filtered_data$rt_pcr_result_pos == "Sim")
igg_igm_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$igm_result == "Positivo")
igg_rt_pcr_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")
igm_rt_pcr_count <- sum(filtered_data$igm_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")
all_three_count <- sum(filtered_data$igg_result == "Positivo" & filtered_data$igm_result == "Positivo" & filtered_data$rt_pcr_result_pos == "Sim")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = igg_count, 
           IgM = igm_count, 
           RT_PCR = rt_pcr_count),
  category.names = c("IgG", "IgM", "RT-PCR"),
  filename = NULL
)

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list("IgG" = igg_count, "RT-PCR" = rt_pcr_count, "IgM" = igm_count),
  category.names = c("IgG", "RT-PCR", "IgM"),
  filename = NULL
)


# Exibir o diagrama de Venn com os números
grid.draw(venn.plot)






# Carregar a biblioteca VennDiagram
library(VennDiagram)

# Supondo que "dat_maric_selec" seja o nome do seu dataframe

# Transformar os valores de rt_pcr_result_pos para "Positivo" e "Negativo"
dat_maric_selec$rt_pcr_result_pos <- ifelse(dat_maric_selec$rt_pcr_result_pos == "Sim", "Positivo", "Negativo")

# Remover os valores missing
dat_maric_selec <- na.omit(dat_maric_selec)

# Contar o número de casos positivos para cada variável
igg_pos <- sum(dat_maric_selec$igg_result == "Positivo")
igm_pos <- sum(dat_maric_selec$igm_result == "Positivo")
rt_pcr_pos <- sum(dat_maric_selec$rt_pcr_result_pos == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = igg_pos, IgM = igm_pos, RT_PCR = rt_pcr_pos),
  category.names = c("IgG", "IgM", "RT-PCR"),
  filename = NULL
)

# Exibir o diagrama de Venn
grid.draw(venn.plot)






















# Carregar a biblioteca VennDiagram
library(VennDiagram)

# Criar o novo dataset com as variáveis igg_result, rt_pcr_result_pos e igm_result
Venn_data <- dat_maric_selec[, c("igg_result", "rt_pcr_result_pos", "igm_result")]

# Transformar os valores de rt_pcr_result_pos para "Positivo" e "Negativo"
Venn_data$rt_pcr_result_pos <- ifelse(Venn_data$rt_pcr_result_pos == "Sim", "Positivo", "Negativo")

# Remover os valores missing
Venn_data <- na.omit(Venn_data)

# Contar o número de casos positivos para cada variável
igg_pos <- sum(Venn_data$igg_result == "Positivo")
igm_pos <- sum(Venn_data$igm_result == "Positivo")
rt_pcr_pos <- sum(Venn_data$rt_pcr_result_pos == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = igg_pos, IgM = igm_pos, RT_PCR = rt_pcr_pos),
  category.names = c("IgG", "IgM", "RT-PCR"),
  filename = NULL
)

# Exibir o diagrama de Venn

grid.draw(venn.plot)















# Carregar a biblioteca VennDiagram
library(VennDiagram)

# Criar o novo conjunto de dados Venn_data
Venn_data <- dat_maric_selec[, c("igg_result", "rt_pcr_result_pos", "igm_result")]

# Transformar os valores de rt_pcr_result_pos
Venn_data$rt_pcr_result_pos <- ifelse(Venn_data$rt_pcr_result_pos == "Sim", "Positivo", "Negativo")

# Remover os valores missing
Venn_data <- na.omit(Venn_data)

# Filtrar os casos positivos
Venn_data_pos <- subset(Venn_data, igg_result == "Positivo" | rt_pcr_result_pos == "Positivo" | igm_result == "Positivo")

# Criar o diagrama de Venn
venn.plot <- venn.diagram(
  x = list(IgG = which(Venn_data_pos$igg_result == "Positivo"),
           RT_PCR = which(Venn_data_pos$rt_pcr_result_pos == "Positivo"),
           IgM = which(Venn_data_pos$igm_result == "Positivo")),
  category.names = c("IgG", "RT-PCR", "IgM"),
  filename = NULL
)

# Exibir o diagrama de Venn
grid.draw(venn.plot)






















# Criar o dataframe com os dados
data <- data.frame(
  Delta_Tempo = c("0 a 1 semana", "1 a 2 semanas", "2 a 3 semanas", "2 a 3 semanas", "1 a 2 semanas", "2 a 3 semanas", "3 a 4 semanas"),
  Numero_Pacientes = c(743, 82, 40, 83, 150, 322, 313),
  Tipo_Teste = c("RT-PCR", "RT-PCR e IgM", "RT-PCR e IgG", "RT-PCR, IgM e IgG", "IgM", "IgM e IgG", "IgG")
)

# Criar o gráfico de barras
ggplot(data, aes(x = Delta_Tempo, y = Numero_Pacientes, fill = Tipo_Teste)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  labs(title = "Número de Pacientes por Delta T de Diagnóstico",
       x = "Delta T (tempo)",
       y = "Número de Pacientes") +
  scale_fill_brewer(palette = "Set1") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


library(pacman)
p_load(EnvStats)
propTestN(p.or.p1 = 0.1, p0.or.p2 = 0.07,
          power = 0.8, approx = FALSE, alpha = 0.05)















names(dat_maric_selec)

table(dat_maric_selec$rt_pcr_result_pos, useNA = "always")
table(dat_maric_selec$igm_result, useNA = "always")
table(dat_maric_selec$igg_result, useNA = "always")





dat_maric_selec <- dat_maric_selec %>%
  mutate(
    cronologia_de_resultados = case_when(
      rt_pcr_result_pos == "Sim" & igm_result == "Negativo" & igg_result == "Negativo" ~ "1 - Infecção recente (RT-PCR isolado)",
      rt_pcr_result_pos == "Sim" & igm_result == "Positivo" & igg_result == "Negativo" ~ "2 - Infecção aguda (RT-PCR + IgM)",
      rt_pcr_result_pos == "Sim" & igm_result == "Positivo" & igg_result == "Positivo" ~ "3 - Infecção em transição (RT-PCR + IgM + IgG)",
      rt_pcr_result_pos == "Sim" & igm_result == "Negativo" & igg_result == "Positivo" ~ "4 - Nova infecção com IgG positivo",
      rt_pcr_result_pos == "Não" & igm_result == "Positivo" & igg_result == "Negativo" ~ "5 - IgM isolado (possível infecção recente passada)",
      rt_pcr_result_pos == "Não" & igm_result == "Positivo" & igg_result == "Positivo" ~ "6 - Resolução da infecção (IgM + IgG)",
      rt_pcr_result_pos == "Não" & igm_result == "Negativo" & igg_result == "Positivo" ~ "7 - Infecção passada ou vacinado (IgG isolado)",
      rt_pcr_result_pos == "Não" & igm_result == "Negativo" & igg_result == "Negativo" ~ "8 - Sem evidência de infecção"
    )
  )








library(dplyr)

dat_maric_selec <- dat_maric_selec %>%
  mutate(
    cronologia_de_resultados = case_when(
      rt_pcr_result_pos == "Sim" & igm_result == "Não" & igg_result == "Não" ~ "1 - Infecção recente (RT-PCR isolado)",
      rt_pcr_result_pos == "Sim" & igm_result == "Sim" & igg_result == "Não" ~ "2 - Infecção aguda (RT-PCR + IgM)",
      rt_pcr_result_pos == "Sim" & igm_result == "Sim" & igg_result == "Sim" ~ "3 - Infecção em transição (RT-PCR + IgM + IgG)",
      rt_pcr_result_pos == "Sim" & igm_result == "Não" & igg_result == "Sim" ~ "4 - Nova infecção com IgG positivo",
      rt_pcr_result_pos == "Não" & igm_result == "Sim" & igg_result == "Não" ~ "5 - IgM isolado (possível infecção recente passada)",
      rt_pcr_result_pos == "Não" & igm_result == "Sim" & igg_result == "Sim" ~ "6 - Resolução da infecção (IgM + IgG)",
      rt_pcr_result_pos == "Não" & igm_result == "Não" & igg_result == "Sim" ~ "7 - Infecção passada ou vacinado (IgG isolado)",
      rt_pcr_result_pos == "Não" & igm_result == "Não" & igg_result == "Não" ~ "8 - Sem evidência de infecção"
    )
  )





# Transformando em fator ordenado
dat_maric_selec$cronologia_de_resultados <- factor(
  dat_maric_selec$cronologia_de_resultados,
  levels = c(
    "1 - Infecção recente (RT-PCR isolado)",
    "2 - Infecção aguda (RT-PCR + IgM)",
    "3 - Infecção em transição (RT-PCR + IgM + IgG)",
    "4 - Nova infecção com IgG positivo",
    "5 - IgM isolado (possível infecção recente passada)",
    "6 - Resolução da infecção (IgM + IgG)",
    "7 - Infecção passada ou vacinado (IgG isolado)",
    "8 - Sem evidência de infecção"
  ),
  ordered = TRUE
)




library(dplyr)
library(janitor)

dat_maric_selec %>%
  tabyl(cronologia_de_resultados) %>%
  adorn_pct_formatting(digits = 1)


prop.table(table(dat_maric_selec$cronologia_de_resultados)) * 100



# Carregando os pacotes necessários
library(ggplot2)
library(dplyr)
library(forcats)

# Criando o gráfico de barras com proporções da variável 'cronologia_de_resultados'
dat_maric_selec %>%
  filter(!is.na(cronologia_de_resultados)) %>%  # Remove valores NA
  count(cronologia_de_resultados) %>%
  mutate(proporcao = n / sum(n)) %>%
  ggplot(aes(x = fct_reorder(cronologia_de_resultados, -proporcao), y = proporcao)) +
  geom_col(fill = "#2E86AB") +
  geom_text(aes(label = scales::percent(proporcao, accuracy = 0.1)), 
            vjust = -0.5, size = 3.5) +
  labs(
    title = "Distribuição dos Resultados Sorológicos e RT-PCR",
    x = "Classificação Cronológica",
    y = "Proporção",
    caption = "Base: dat_maric_selec (sem NA)"
  ) +
  scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
  theme_minimal(base_size = 12) +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))







# Carregando os pacotes necessários
library(ggplot2)
library(dplyr)
library(forcats)

# Definindo a ordem cronológica desejada como fator
ordem_cronologica <- c(
  "1 - Infecção recente (RT-PCR isolado)",
  "2 - Infecção aguda (RT-PCR + IgM)",
  "3 - Infecção em transição (RT-PCR + IgM + IgG)",
  "4 - Nova infecção com IgG positivo",
  "5 - IgM isolado (possível infecção recente passada)",
  "6 - Resolução da infecção (IgM + IgG)",
  "7 - Infecção passada ou vacinado (IgG isolado)",
  "8 - Sem evidência de infecção"
)

# Criando o gráfico com ordem cronológica
dat_maric_selec %>%
  filter(!is.na(cronologia_de_resultados)) %>%
  mutate(cronologia_de_resultados = factor(cronologia_de_resultados, levels = ordem_cronologica)) %>%
  count(cronologia_de_resultados) %>%
  mutate(proporcao = n / sum(n)) %>%
  ggplot(aes(x = cronologia_de_resultados, y = proporcao)) +
  geom_col(fill = "#2E86AB") +
  geom_text(aes(label = scales::percent(proporcao, accuracy = 0.1)), 
            vjust = -0.5, size = 3.5) +
  labs(
    title = "Distribuição Cronológica dos Resultados Sorológicos e RT-PCR",
    x = "Classificação Cronológica",
    y = "Proporção",
    caption = "Base: dat_maric_selec (sem NA)"
  ) +
  scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
  theme_minimal(base_size = 12) +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))


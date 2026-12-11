### Code for ConRR Team Activity ###

# Script to directly answer activity questions; figures and explanations in other documents

# Import and preprocessing

# Install packages for use
install.packages("openxlsx")
# Library for xlsx import
library(openxlsx)
library(dplyr)
library(tidyr)

# Import team data
TEAM_DATA <- read.xlsx("Team Dataset.xlsx")
A_df <- read.xlsx("A.xlsx")
B_df <- read.xlsx("B.xlsx")
P_df <- read.xlsx("P.xlsx")
POP_df <- readRDS("POP.rds")
SE_df <- read.xlsx("SouthEast.xlsx")

# Glance at datasets
head(TEAM_DATA)
head(A_df)
head(B_df)
head(P_df)
head(POP_df)
head(SE_df)
summary(TEAM_DATA)


# Check unique values within columns of interest
unique(TEAM_DATA$Current.Mental.Health)
unique(TEAM_DATA$Physical.Health.Problems.Currently)
unique(TEAM_DATA$Gender)
unique(TEAM_DATA$Belief)

# Columns to match: Age, PH, MH, Belief, Gender, Region
# Q1

# TEAM_DATA <- 
#log_reg <- glm(Belief ~ Physical.Health.Problems.Currently, data = TEAM_DATA)


SE_df <- rename(SE_df, PH = Phusical)
SE_df <- rename(SE_df, MH = Mental)

SE_df$PH <- recode(SE_df$PH, NO = "N", YES = "Y")

SE_ready <- SE_df[, c(1:3, 5, 7:8) ]


P_ready <- P_df[, c("Age", "PH", "MH", "Belief", "Gender", "Region") ]

A_ready <- A_df[, c("Age", "PH", "MH", "Belief", "Gender", "Region") ]

B_ready <- B_df[, c("Age", "PH", "MH", "Belief", "Gender", "Region") ]

TEAM_DATA <- rename(TEAM_DATA, PH = Physical.Health.Problems.Currently)
TEAM_DATA <- rename(TEAM_DATA, MH = Current.Mental.Health)

TEAM_ready <- TEAM_DATA[, c("Age", "PH", "MH", "Belief", "Gender", "Region") ]
  
  
# Q2

df_merged <- rbind(A_ready, B_ready, P_ready, SE_ready, TEAM_ready)
unique(df_merged$PH)
unique(df_merged$MH)
unique(df_merged$Belief)
unique(df_merged$Gender)
df_merged$PH <- recode_values(df_merged$PH, "N" ~ 0, "Y"~ 1, "No" ~ 0, "Yes" ~ 1, "No response" ~ NA, "Yes - Often" ~ 1, "No " ~ 0, "Yes - Sometimes" ~ 1)
df_merged$MH <- recode(df_merged$MH, N = 0, Y = 1)
df_merged$Belief <- recode(df_merged$Belief, N = 0, Y = 1)
df_merged$Gender <- recode_values(df_merged$Belief, "No response" ~ NA, "PNTS" ~ NA )

# Drops NAs, cuts half of observations
df_analysis <- drop_na(df_merged)


# Check again

unique(df_merged$PH)
unique(df_merged$MH)
unique(df_merged$Belief)
unique(df_merged$Gender)


# Q1 Log REG
log_reg <- glm(Belief ~ PH + MH + Age + Gender, df_analysis, family = binomial)
summary(log_reg)
exp(confint(log_reg))
exp(log_reg$coefficients)













### Code for ConRR Team Activity ###

# Script to directly answer activity questions; figures and explanations in other documents

# Import and preprocessing

# Install packages for use
install.packages("openxlsx")
# Library for xlsx import
library(openxlsx)

# Import team data
TEAM_DATA <- read.xlsx("Team Dataset.xlsx")

# Glance at dataset
head(TEAM_DATA)
summary(TEAM_DATA)

# Check unique values within columns of interest
unique(TEAM_DATA$Current.Mental.Health)
unique(TEAM_DATA$Physical.Health.Problems.Currently)
unique(TEAM_DATA$Gender)

# Q1



# Q2




# Q3



# Q4












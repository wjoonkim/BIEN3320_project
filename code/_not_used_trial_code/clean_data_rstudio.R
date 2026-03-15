# Set the working directory
setwd("c:/Users/papil/Desktop/BIEN 3320 Project/Processed data")

# Check if the 'tidyverse' and 'janitor' packages are installed; if not, install them
if (!requireNamespace("tidyverse", quietly = TRUE)) {
  install.packages("tidyverse")
}
if (!requireNamespace("janitor", quietly = TRUE)) {
  install.packages("janitor")
}

# Load required libraries
library(tidyverse)
library(janitor)

# Read the CSV file
expression_data <- read_csv("EC_ctrl_vs_Braak_1&2_raw.csv")

# Clean the column names
expression_data <- expression_data %>%
  clean_names()

# Inspect the cleaned column names
head(colnames(expression_data))

# Clean and format the data
expression_data_clean <- expression_data %>%
  clean_names() %>%
  drop_na() %>%
  mutate(Gene = as.character("Gene"),
         across(starts_with("control"), as.numeric),
         across(starts_with("ad_i_ii"), as.numeric))

# Check the cleaned data
head(expression_data_clean)

# Save the cleaned data to a new CSV file
write_csv(expression_data_clean, "expression_data_clean.csv")

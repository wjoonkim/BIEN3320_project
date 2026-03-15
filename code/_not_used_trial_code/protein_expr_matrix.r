# Set the working directory
setwd("c:/Users/papil/Desktop/BIEN 3320 Project/Processed data")

# Check if the 'tidyverse' package is installed; if not, install them
if (!requireNamespace("tidyverse", quietly = TRUE)) {
  install.packages("tidyverse")
}

# Load required libraries
library(dplyr)
library(tidyr)
library(ggplot2)

# Read the processed data file (replace "data_file.csv" with your actual file name)
data <- read.csv("EC_all_protein_expr_raw.csv", stringsAsFactors = FALSE)

# Print the column names to identify the relevant columns in your data
print(colnames(data))

# Replace the column names below with the actual columns in your data:
# - "Protein_ID" with the column containing protein identifiers
# - "sample_columns" with the range of columns containing expression values for each sample
protein_id_column <- "Protein_ID"
sample_columns <- 2:ncol(data)  # Adjust this range to match the columns containing sample expression values

# Extract protein expression data
protein_expression_data <- data %>%
  select(protein_id_column, sample_columns)

# Function to create new column names based on the original names (optional)
#rename_columns <- function(col_name) {
#  if (grepl("AD", col_name)) {
#    return(paste("AD", col_name, sep = "_"))
#  } else if (grepl("Control", col_name)) {
#    return(paste("Control", col_name, sep = "_"))
#  } else {
#    return(col_name)
#  }
#}

# Rename the columns using the function (optional)
#colnames(protein_expression_data) <- sapply(colnames(protein_expression_data), rename_columns)

# Create a "long" format data frame, with a column for protein IDs, a column for sample IDs, and a column for expression values
long_data <- protein_expression_data %>%
  gather(Sample_ID, Expression_Value, -Protein_ID)

# Remove duplicates based on the combination of Protein_ID and Sample_ID
long_data_clean <- long_data %>%
  distinct(Protein_ID, Sample_ID, .keep_all = TRUE)

# ----- Mean value of duplicated Protein_ID instead of removal ----- #
# Aggregate duplicates based on the combination of Protein_ID and Sample_ID using the mean
#long_data_aggregated <- long_data %>%
  #group_by(Protein_ID, Sample_ID) %>%
  #summarise(Expression_Value = mean(Expression_Value, na.rm = TRUE))

# Use the aggregated data with the spread() function
#expression_matrix <- spread(long_data_aggregated, Sample_ID, Expression_Value)
# ------------------------------------------------------------------ #

# Use the cleaned data with the spread() function
expression_matrix <- spread(long_data_clean, Sample_ID, Expression_Value)

# Rows as proteins and columns as samples
rownames(expression_matrix) <- expression_matrix$Protein_ID
expression_matrix <- expression_matrix[, -1]

# Export expression_matrix to a .csv file
write.csv(expression_matrix, "protein_expression_matrix.csv", row.names = TRUE)

# Export expression_matrix to a .txt file
#write.table(expression_matrix, "protein_expression_matrix.txt", sep = "\t", row.names = TRUE)

# Print the expression matrix, only possible for small matrix (optional)
#print(expression_matrix)

# Select the column (sample) you want to visualize
sample_name <- "AD_III_IV_3"
sample_data <- expression_matrix[[sample_name]]

# Create a data frame for ggplot2
sample_df <- data.frame(Expression_Value = sample_data)

# Create the histogram plot
histogram_plot <- ggplot(sample_df, aes(x = Expression_Value)) +
  geom_histogram(binwidth = 0.5, color = "black", fill = "lightblue") +
  labs(title = paste("Histogram of", sample_name),
       x = "Expression Value",
       y = "Frequency") +
  theme_minimal()

# Display the plot
print(histogram_plot)
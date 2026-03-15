if (!requireNamespace("tidyverse", quietly = TRUE)) {
  install.packages("tidyverse")
}

library(tidyverse)

# Histogram #
# Select the column (sample) you want to visualize
sample_name <- "AD_III_IV_3"
sample_data <- protein_data[[sample_name]]

# Create a data frame for ggplot2
sample_df <- data.frame(Expression_Value = sample_data)

# Calculate the total frequency
total_frequency <- length(sample_data)

# Create the histogram plot
histogram_plot <- ggplot(sample_df, aes(x = Expression_Value)) +
  geom_histogram(binwidth = 0.5, color = "black", fill = "lightblue") +
  labs(title = "AD III-IV Sample 3",
       x = "Expression Value",
       y = "Frequency") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5), # center the title
        axis.line = element_line(color = "black", size = 0.5), # solid line axes
        panel.grid = element_blank()) + # remove grid lines
  #scale_fill_manual(values = c("Group 1" = "lightblue"), # define colors and labels in the legend
                    #labels = c("Group 1")) +
  labs(caption = paste("Total:", total_frequency, "proteins")) # add a footnote

# Display the plot
print(histogram_plot)


# Boxplot #
# Select the relevant columns
df <- protein_data[, c("Gene", "Control_1", "Control_2", "Control_3", "Control_4", "Control_5", 
                       "AD_I_II_1", "AD_I_II_2", "AD_I_II_3", "AD_I_II_4", 
                       "AD_III_IV_1", "AD_III_IV_2", "AD_III_IV_3", "AD_III_IV_4", "AD_III_IV_5", 
                       "AD_V_VI_1", "AD_V_VI_2", "AD_V_VI_3", "AD_V_VI_4", "AD_V_VI_5")]

# Reshape the data from wide to long format
df_long <- pivot_longer(df, cols = -Gene, names_to = "Samples", values_to = "Expression_Value")

# Remove underscores from legend labels
df_long$Samples <- str_replace_all(df_long$Samples, "_", " ")

# Create a boxplot
boxplot <- ggplot(df_long, aes(x = Samples, y = Expression_Value, fill = Samples)) +
  geom_boxplot() +
  labs(title = "Sample Protein Expression Data",
       x = "Samples",
       y = "Expression Value") +
  theme_minimal() +
  theme(axis.text.x = element_blank(),
        plot.title = element_text(hjust = 0.5),
        panel.grid = element_blank(),
        #panel.grid.major = element_line(color = "grey", size = 0.5,
                                        #lineend = "butt"),
        axis.line = element_line(color = "black", size = 0.2),
        axis.ticks = element_line(color = "black", size = 0.1)) +
  scale_y_continuous(breaks = seq(-10, 10, by = 2))

# Display the boxplot
boxplot


# Violin plot #
# Create a violin plot (not very nice...)
violinplot <- ggplot(df_long, aes(x = Samples, y = Expression_Value, fill = Samples)) +
  geom_violin() +
  labs(title = "Distribution of Protein Expression Data",
       x = "Samples",
       y = "Expression Value") +
  theme_minimal() +
  theme(axis.text.x = element_blank())

# Display the boxplot
violinplot
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")
BiocManager::install("limma")

# Load the required library
library(limma)

# Read the expression data
protein_expression_matrix <- read.csv('protein_expression_matrix.csv', row.names = 1)

# Define the group labels for each sample
group_labels <- c(rep("AD_I_II", 4), rep("AD_III_IV", 5), rep("AD_V_VI", 5), rep("Control", 5))

# Create the design matrix
design <- model.matrix(~ 0 + factor(group_labels))
colnames(design) <- levels(factor(group_labels))

# Perform the linear model fit
fit <- lmFit(protein_expression_matrix, design)

# Set up contrasts
contrast.matrix <- makeContrasts(
  AD_I_II_vs_Control = AD_I_II - Control,
  AD_III_IV_vs_Control = AD_III_IV - Control,
  AD_V_VI_vs_Control = AD_V_VI - Control,
  levels = design
)

# Apply the contrasts to the linear model
fit2 <- contrasts.fit(fit, contrast.matrix)

# Compute the empirical Bayes moderated statistics
fit2 <- eBayes(fit2)

# ----- FDR (BH), no significant proteins ----- #
# Extract the differentially expressed genes for each comparison
#results_AD_I_II_vs_Control <- topTable(fit2, coef = "AD_I_II_vs_Control", number = nrow(protein_expression_matrix))
#results_AD_III_IV_vs_Control <- topTable(fit2, coef = "AD_III_IV_vs_Control", number = nrow(protein_expression_matrix))
#results_AD_V_VI_vs_Control <- topTable(fit2, coef = "AD_V_VI_vs_Control", number = nrow(protein_expression_matrix))

# Write the results to CSV files
#write.csv(results_AD_I_II_vs_Control, "results_AD_I_II_vs_Control.csv")
#write.csv(results_AD_III_IV_vs_Control, "results_AD_III_IV_vs_Control.csv")
#write.csv(results_AD_V_VI_vs_Control, "results_AD_V_VI_vs_Control.csv")
# --------------------------------------------- #

# ----- Bonferroni even less significant ----- #
# Extract the differentially expressed genes for each comparison using Bonferroni correction
#results_AD_I_II_vs_Control <- topTable(fit2, coef = "AD_I_II_vs_Control", number = nrow(protein_expression_matrix), adjust.method = "bonferroni")
#results_AD_III_IV_vs_Control <- topTable(fit2, coef = "AD_III_IV_vs_Control", number = nrow(protein_expression_matrix), adjust.method = "bonferroni")
#results_AD_V_VI_vs_Control <- topTable(fit2, coef = "AD_V_VI_vs_Control", number = nrow(protein_expression_matrix), adjust.method = "bonferroni")

# Write the results to CSV files
#write.csv(results_AD_I_II_vs_Control, "results_AD_I_II_vs_Control_bonferroni.csv")
#write.csv(results_AD_III_IV_vs_Control, "results_AD_III_IV_vs_Control_bonferroni.csv")
#write.csv(results_AD_V_VI_vs_Control, "results_AD_V_VI_vs_Control_bonferroni.csv")
# -------------------------------------------- #
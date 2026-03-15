# Function to check and install missing CRAN packages
install_missing_cran_packages <- function(package) {
  if (!requireNamespace(package, quietly = TRUE)) {
    install.packages(package)
  }
  library(package, character.only = TRUE)
}

# Function to check and install missing Bioconductor packages
install_missing_bioconductor_packages <- function(package) {
  if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager")
  }
  if (!requireNamespace(package, quietly = TRUE)) {
    BiocManager::install(package)
  }
  library(package, character.only = TRUE)
}

# Install and load CRAN packages
install_missing_cran_packages("ggplot2")
install_missing_cran_packages("pheatmap")
install_missing_cran_packages("dunn.test")

# Install and load Bioconductor packages
install_missing_bioconductor_packages("clusterProfiler")

# Load required libraries
library(ggplot2)
library(clusterProfiler)
library(pheatmap)
library(dunn.test)

# ==========================
# === Data Preprocessing ===
# ==========================

# Assuming expression_matrix is a matrix of z-score transformed data with rows as proteins and columns as samples

# Create a group vector indicating the condition of each sample
# Adjust this vector to match the number of samples and the corresponding conditions
group <- factor(c(
  rep("AD_I_II_", 4),
  rep("AD_III_IV_", 5),
  rep("AD_V_VI_", 5),
  rep("Control_", 5)
))


# ========================================
# === Differential Expression Analysis === 
# ========================================

# Perform Kruskal-Wallis test for each protein
kruskal_test_results <- apply(expression_matrix, 1, function(x) kruskal.test(x ~ group)$p.value)

wilcox_test_results_list <- lapply(1:nrow(expression_matrix), function(i) {
  x <- data.frame(value = as.numeric(as.vector(expression_matrix[i, ])), group = group, row.names = colnames(expression_matrix))
  
  wilcox_result <- pairwise.wilcox.test(x$value, x$group, p.adjust.method = "BH")
  
  print(wilcox_result$p.value)  # Add this line to print the p-value matrix
  
  return(c(
    AD_I_II_vs_Control = wilcox_result$p.value["AD_I_II_", "Control_"],
    AD_III_IV_vs_Control = wilcox_result$p.value["AD_III_IV_", "Control_"],
    AD_V_VI_vs_Control = wilcox_result$p.value["AD_V_VI_", "Control_"]
  ))
})

wilcox_test_results <- do.call(rbind, wilcox_test_results_list)

# Combine Kruskal-Wallis and Wilcoxon rank-sum test results
de_results <- data.frame(
  Protein = rownames(expression_matrix),
  Kruskal_Wallis_P = kruskal_test_results,
  Wilcoxon_AD_I_II_vs_Control_P = wilcox_test_results[, "AD_I_II_vs_Control"],
  Wilcoxon_AD_III_IV_vs_Control_P = wilcox_test_results[, "AD_III_IV_vs_Control"],
  Wilcoxon_AD_V_VI_vs_Control_P = wilcox_test_results[, "AD_V_VI_vs_Control"]
)

# Filter the differentially expressed proteins using an adjusted p-value threshold of 0.05
de_proteins_AD_I_II_vs_Control <- de_results[de_results$Wilcoxon_AD_I_II_vs_Control_P <= 0.05, ]
de_proteins_AD_III_IV_vs_Control <- de_results[de_results$Wilcoxon_AD_III_IV_vs_Control_P <= 0.05, ]
de_proteins_AD_V_VI_vs_Control <- de_results[de_results$Wilcoxon_AD_V_VI_vs_Control_P <= 0.05, ]

# Print the differentially expressed proteins
print(de_proteins_AD_I_II_vs_Control)
print(de_proteins_AD_III_IV_vs_Control)
print(de_proteins_AD_V_VI_vs_Control)

# ====================
# === Volcano Plot ===
# ====================

# Create a custom function to generate the volcano plot
volcano_plot <- function(de_results, title = "") {
  de_results$Significance <- "Not Significant"
  de_results$Significance[de_results$FDR <= 0.05 & abs(de_results$logFC) >= 1] <- "Upregulated"
  de_results$Significance[de_results$FDR <= 0.05 & abs(de_results$logFC) < 1] <- "Downregulated"

  ggplot(data = de_results, aes(x = logFC, y = -log10(FDR), color = Significance)) +
    geom_point(alpha = 0.8) +
    theme_minimal() +
    theme(legend.position = "bottom") +
    labs(title = title, x = "log2 Fold Change", y = "-log10 Adjusted p-value", color = "Significance") +
    scale_color_manual(values = c("blue", "gray", "red"))
}

# Generate the volcano plot for the differentially expressed proteins
volcano_plot(de_results, title = "Differentially Expressed Proteins in AD")

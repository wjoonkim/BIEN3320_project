# Set the working directory
setwd("c:/Users/papil/Desktop/BIEN 3320 Project/Processed data")

# Check if required packages are installed; if not, install them
if (!require("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}
if (!requireNamespace("EnhancedVolcano", quietly = TRUE)) {
  BiocManager::install("EnhancedVolcano")
}
if (!requireNamespace("tidyverse", quietly = TRUE)) {
  install.packages("tidyverse")
}

# Load the required libraries
library(tidyverse)
library(EnhancedVolcano)

# Read the data
protein_data <- read.csv("EC_Quantified_Protein.csv", header = TRUE)

# ----- AD I-II vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
sig_protein_AD_I_II <- protein_data[(protein_data$p_AD_I_II_Control < 0.05) &
                                  (abs(protein_data$Log2_FC_AD_I_II_Control) > 1),]

# Filter the significant genes based on the interested genes
#sig_protein_AD_I_II_interest <- sig_protein_AD_I_II[sig_protein_AD_I_II$Gene %in% 
                                                  #c("APP", "ACTB", "MAPT"),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
protein_volcano_AD_I_II <- EnhancedVolcano(protein_data,
                                         #lab = ifelse(protein_data$Gene %in% 
                                                        #c("APP", "ACTB", "MAPT"),
                                                      #protein_data$Gene, ""),
                                         lab = protein_data$Gene,
                                         x = "Log2_FC_AD_I_II_Control",
                                         y = "p_AD_I_II_Control",
                                         pCutoff = 0.05,
                                         FCcutoff = 1,
                                         title = "EC Proteins: AD I-II vs Control",
                                         cutoffLineWidth = 0.5,
                                         pointSize = 2.0,
                                         labSize = 4.0,
                                         colAlpha = 0.7,
                                         selectLab = "APP",
                                         caption = paste("Total =", 
                                                         nrow(protein_data), 
                                                         "proteins",
                                                         "\nSignificant =", 
                                                         nrow(sig_protein_AD_I_II), 
                                                         "proteins")) +
  #geom_text(data = sig_protein_AD_I_II_interest, aes(x = Log2_FC_AD_I_II_Control, 
                                                   #y = -log10(p_AD_I_II_Control), 
                                                   #label = Gene), 
            #size = 3.0, 
            #color = "black") +
  scale_x_continuous(breaks = seq(-5, 5, by = 1)) +
  scale_y_continuous(breaks = seq(0, 5, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(protein_volcano_AD_I_II)

# Create a CSV file that lists significant proteins
write.csv(sig_protein_AD_I_II, "sig_protein_AD_I_II.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_protein_gene_AD_I_II <- sig_protein_AD_I_II$Gene



# ----- AD III-IV vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
sig_protein_AD_III_IV <- protein_data[(protein_data$p_AD_III_IV_Control < 0.05) &
                                    (abs(protein_data$Log2_FC_AD_III_IV_Control) > 1),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
protein_volcano_AD_III_IV <- EnhancedVolcano(protein_data,
                                           lab = protein_data$Gene,
                                           x = "Log2_FC_AD_III_IV_Control",
                                           y = "p_AD_III_IV_Control",
                                           pCutoff = 0.05,
                                           FCcutoff = 1,
                                           title = "EC Proteins: AD III-IV vs Control",
                                           cutoffLineWidth = 0.5,
                                           pointSize = 2.0,
                                           labSize = 4.0,
                                           colAlpha = 0.7,
                                           selectLab = "APP",
                                           caption = paste("Total =", 
                                                           nrow(protein_data), 
                                                           "proteins",
                                                           "\nSignificant =", 
                                                           nrow(sig_protein_AD_III_IV), 
                                                           "proteins")) +
  scale_x_continuous(breaks = seq(-5, 5, by = 1)) +
  scale_y_continuous(breaks = seq(0, 7, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(protein_volcano_AD_III_IV)

# Create a CSV file that lists significant proteins
write.csv(sig_protein_AD_III_IV, "sig_protein_AD_III_IV.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_protein_gene_AD_III_IV <- sig_protein_AD_III_IV$Gene



# ----- AD V-VI vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
sig_protein_AD_V_VI <- protein_data[(protein_data$p_AD_V_VI_Control < 0.05) &
                                  (abs(protein_data$Log2_FC_AD_V_VI_Control) > 1),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
protein_volcano_AD_V_VI <- EnhancedVolcano(protein_data,
                                         lab = protein_data$Gene,
                                         x = "Log2_FC_AD_V_VI_Control",
                                         y = "p_AD_V_VI_Control",
                                         pCutoff = 0.05,
                                         FCcutoff = 1,
                                         title = "EC Proteins: AD V-VI vs Control",
                                         cutoffLineWidth = 0.5,
                                         pointSize = 2.0,
                                         labSize = 4.0,
                                         colAlpha = 0.7,
                                         selectLab = "APP", # label only the interested genes
                                         caption = paste("Total =", 
                                                         nrow(protein_data), 
                                                         "proteins",
                                                         "\nSignificant =", 
                                                         nrow(sig_protein_AD_V_VI), 
                                                         "proteins")) +
  scale_x_continuous(breaks = seq(-5, 5, by = 1)) +
  scale_y_continuous(breaks = seq(0, 7, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(protein_volcano_AD_V_VI)

# Create a CSV file that lists significant proteins
write.csv(sig_protein_AD_V_VI, "sig_protein_AD_V_VI.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_protein_gene_AD_V_VI <- sig_protein_AD_V_VI$Gene


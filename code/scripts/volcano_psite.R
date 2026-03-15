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
psite_data <- read.csv("EC_Quantified_Phosphoprotein_clean.csv", header = TRUE)

# ----- AD I-II vs Control ----- #
# Filter the psite_data data frame based on p-value and fold change cutoffs
sig_psite_AD_I_II <- psite_data[(psite_data$p_AD_I_II_Control < 0.05) &
                                  (abs(psite_data$Log2_FC_AD_I_II_Control) > 1),]

# Filter the significant genes based on the interested genes
#sig_psite_AD_I_II_interest <- sig_psite_AD_I_II[sig_psite_AD_I_II$Gene %in% 
                                                  #c("APP", "ACTB", "MAPT"),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
psite_volcano_AD_I_II <- EnhancedVolcano(psite_data,
                                        #lab = ifelse(psite_data$Gene %in% 
                                                        #c("APP", "ACTB", "MAPT"),
                                                        #psite_data$Gene, ""),
                                        lab = psite_data$Gene,
                                        x = "Log2_FC_AD_I_II_Control",
                                        y = "p_AD_I_II_Control",
                                        pCutoff = 0.05,
                                        FCcutoff = 1,
                                        title = "EC Phosphosites: AD I-II vs Control",
                                        cutoffLineWidth = 0.5,
                                        pointSize = 2.0,
                                        labSize = 4.0,
                                        colAlpha = 0.7,
                                        selectLab = "ACTB",
                                        caption = paste("Total =", 
                                                        nrow(psite_data), 
                                                        "p-sites",
                                                        "\nSignificant =", 
                                                        nrow(sig_psite_AD_I_II), 
                                                        "p-sites")) +
  #geom_text(data = sig_psite_AD_I_II_interest, aes(x = Log2_FC_AD_I_II_Control, 
                                                   #y = -log10(p_AD_I_II_Control), 
                                                   #label = Gene), 
            #size = 3.0, 
            #color = "black") +
  scale_x_continuous(breaks = seq(-5, 5, by = 1)) +
  scale_y_continuous(breaks = seq(0, 5, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(psite_volcano_AD_I_II)

# Create a CSV file that lists significant p-sites
write.csv(sig_psite_AD_I_II, "sig_psite_AD_I_II.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_psite_gene_AD_I_II <- sig_psite_AD_I_II$Gene



# ----- AD III-IV vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
sig_psite_AD_III_IV <- psite_data[(psite_data$p_AD_III_IV_Control < 0.05) &
                                    (abs(psite_data$Log2_FC_AD_III_IV_Control) > 1),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
psite_volcano_AD_III_IV <- EnhancedVolcano(psite_data,
                                          lab = psite_data$Gene, 
                                          x = "Log2_FC_AD_III_IV_Control",
                                          y = "p_AD_III_IV_Control",
                                          pCutoff = 0.05,
                                          FCcutoff = 1,
                                          title = "EC Phosphosites: AD III-IV vs Control",
                                          cutoffLineWidth = 0.5,
                                          pointSize = 2.0,
                                          labSize = 4.0,
                                          colAlpha = 0.7,
                                          selectLab = "ACTB",
                                          caption = paste("Total =", 
                                                          nrow(psite_data), 
                                                          "p-sites",
                                                          "\nSignificant =", 
                                                          nrow(sig_psite_AD_III_IV), 
                                                          "p-sites")) +
  scale_x_continuous(breaks = seq(-5, 5, by = 1)) +
  scale_y_continuous(breaks = seq(0, 7, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(psite_volcano_AD_III_IV)

# Create a CSV file that lists significant p-sites
write.csv(sig_psite_AD_III_IV, "sig_psite_AD_III_IV.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_psite_gene_AD_III_IV <- sig_psite_AD_III_IV$Gene



# ----- AD V-VI vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
sig_psite_AD_V_VI <- psite_data[(psite_data$p_AD_V_VI_Control < 0.05) &
                                  (abs(psite_data$Log2_FC_AD_V_VI_Control) > 1),]

# EnhancedVolcano plot using Log2 FoldChange and p-value
psite_volcano_AD_V_VI <- EnhancedVolcano(psite_data,
                                        lab = psite_data$Gene,
                                        x = "Log2_FC_AD_V_VI_Control",
                                        y = "p_AD_V_VI_Control",
                                        pCutoff = 0.05,
                                        FCcutoff = 1,
                                        title = "EC Phosphosites: AD V-VI vs Control",
                                        cutoffLineWidth = 0.5,
                                        pointSize = 2.0,
                                        labSize = 4.0,
                                        colAlpha = 0.7,
                                        selectLab = "ACTB", # label only the interested genes
                                        caption = paste("Total =", 
                                                        nrow(psite_data), 
                                                        "p-sites",
                                                        "\nSignificant =", 
                                                        nrow(sig_psite_AD_V_VI), 
                                                        "p-sites")) +
  scale_x_continuous(breaks = seq(-5, 10, by = 1)) +
  scale_y_continuous(breaks = seq(0, 7, by = 1)) +
  theme(panel.grid.major = element_blank(),
        panel.grid.minor = element_blank())

plot(psite_volcano_AD_V_VI)

# Create a CSV file that lists significant p-sites
write.csv(sig_psite_AD_V_VI, "sig_psite_AD_V_VI.csv", row.names = TRUE)

# Extract the gene names of the significant proteins
#sig_psite_gene_AD_V_VI <- sig_psite_AD_V_VI$Gene


# Set the working directory
setwd("c:/Users/papil/Desktop/BIEN 3320 Project/Processed data")

# Check if required packages are installed; if not, install them
if (!requireNamespace("gt", quietly = TRUE)) {
  install.packages("gt")
}
if (!requireNamespace("webshot2", quietly = TRUE)) {
  install.packages("webshot2")
}
if (!requireNamespace("dplyr", quietly = TRUE)) {
  install.packages("dplyr")
}
#if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  #install.packages("rmarkdown")
#}
#if (!requireNamespace("tinytex", quietly = TRUE)) {
  #install.packages("tinytex")
  #tinytex::install_tinytex()
#}

# Load the required libraries
library(gt)
library(webshot2)
library(dplyr)
#library(rmarkdown)

# Read the data
protein_data <- read.csv("EC_Quantified_Protein.csv", header = TRUE)

# ----- AD I-II vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
significant_proteins_AD_I_II <- protein_data[(protein_data$p_AD_I_II_Control < 0.05) &
                                               (abs(protein_data$Log2_FC_AD_I_II_Control) > 1),]

# Filter the significant_proteins data frame to keep only desired columns
select_sig_prot_AD_I_II <- significant_proteins_AD_I_II %>%
  select(Gene, Uniprot, Protein_name, Log2_FC_AD_I_II_Control, p_AD_I_II_Control)

# Create the publication-ready table
table_sig_prot_AD_I_II <- gt(data = select_sig_prot_AD_I_II)

# Customize the publication-ready table
table_sig_prot_AD_I_II <- table_sig_prot_AD_I_II %>%
  cols_label(
    Gene = "Gene",
    Uniprot = "Uniprot",
    Protein_name = "Protein Name",
    Log2_FC_AD_I_II_Control = "Log2 Fold Change",
    p_AD_I_II_Control = "p-value"
  ) %>%
  fmt_number(
    columns = c("Log2_FC_AD_I_II_Control", "p_AD_I_II_Control"),
    decimals = 3
  ) %>%
  tab_header(
    title = "EC Proteins: AD I-II vs Control",
    subtitle = "Proteins with p < 0.05 and |Log2 Fold Change| > 1"
  ) %>%
  tab_footnote(
    footnote = "Source: Ferrer, I. et al., 2021",
    locations = cells_title(groups = "title")
  )

table_sig_prot_AD_I_II

gt::gtsave(table_sig_prot_AD_I_II, filename = "table_sig_prot_AD_I_II.png")


# ----- AD III-IV vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
significant_proteins_AD_III_IV <- protein_data[(protein_data$p_AD_III_IV_Control < 0.05) &
                                                 (abs(protein_data$Log2_FC_AD_III_IV_Control) > 1),]

# Extract the gene names of the significant proteins
significant_gene_AD_III_IV <- significant_proteins_AD_III_IV$Gene

# Filter the significant_proteins data frame to keep only desired columns
select_sig_prot_AD_III_IV <- significant_proteins_AD_III_IV %>%
  select(Gene, Uniprot, Protein_name, Log2_FC_AD_III_IV_Control, p_AD_III_IV_Control)

# Create the publication-ready table
table_sig_prot_AD_III_IV <- gt(data = select_sig_prot_AD_III_IV)

# Customize the publication-ready table
table_sig_prot_AD_III_IV <- table_sig_prot_AD_III_IV %>%
  cols_label(
    Gene = "Gene",
    Uniprot = "Uniprot",
    Protein_name = "Protein Name",
    Log2_FC_AD_III_IV_Control = "Log2 Fold Change",
    p_AD_III_IV_Control = "p-value"
  ) %>%
  fmt_number(
    columns = c("Log2_FC_AD_III_IV_Control", "p_AD_III_IV_Control"),
    decimals = 3
  ) %>%
  tab_header(
    title = "EC Proteins: AD III-IV vs Control",
    subtitle = "Proteins with p < 0.05 and |Log2 Fold Change| > 1"
  ) %>%
  tab_footnote(
    footnote = "Source: Ferrer, I. et al., 2021",
    locations = cells_title(groups = "title")
  )

table_sig_prot_AD_III_IV

gt::gtsave(table_sig_prot_AD_III_IV, filename = "table_sig_prot_AD_III_IV.png")


# ----- AD V-VI vs Control ----- #
# Filter the protein_data data frame based on p-value and fold change cutoffs
significant_proteins_AD_V_VI <- protein_data[(protein_data$p_AD_V_VI_Control < 0.05) &
                                               (abs(protein_data$Log2_FC_AD_V_VI_Control) > 1),]

# Extract the gene names of the significant proteins
significant_gene_AD_V_VI <- significant_proteins_AD_V_VI$Gene

# Filter the significant_proteins data frame to keep only desired columns
select_sig_prot_AD_V_VI <- significant_proteins_AD_V_VI %>%
  select(Gene, Uniprot, Protein_name, Log2_FC_AD_V_VI_Control, p_AD_V_VI_Control)

# Create the publication-ready table
table_sig_prot_AD_V_VI <- gt(data = select_sig_prot_AD_V_VI)

# Customize the publication-ready table
table_sig_prot_AD_V_VI <- table_sig_prot_AD_V_VI %>%
  cols_label(
    Gene = "Gene",
    Uniprot = "Uniprot",
    Protein_name = "Protein Name",
    Log2_FC_AD_V_VI_Control = "Log2 Fold Change",
    p_AD_V_VI_Control = "p-value"
  ) %>%
  fmt_number(
    columns = c("Log2_FC_AD_V_VI_Control", "p_AD_V_VI_Control"),
    decimals = 3
  ) %>%
  tab_header(
    title = "EC Proteins: AD V-VI vs Control",
    subtitle = "Proteins with p < 0.05 and |Log2 Fold Change| > 1"
  ) %>%
  tab_footnote(
    footnote = "Source: Ferrer, I. et al., 2021",
    locations = cells_title(groups = "title")
  )

table_sig_prot_AD_V_VI

gt::gtsave(table_sig_prot_AD_V_VI, filename = "table_sig_prot_AD_V_VI.png")

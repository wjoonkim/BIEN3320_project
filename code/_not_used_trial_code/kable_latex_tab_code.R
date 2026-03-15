if (!requireNamespace("stringr", quietly = TRUE)) {
  install.packages("stringr")
}
if (!requireNamespace("knitr", quietly = TRUE)) {
  install.packages("knitr")
}
if (!requireNamespace("kableExtra", quietly = TRUE)) {
  install.packages("kableExtra")
}

library(knitr)
library(kableExtra)
library(stringr)

# Define a helper function that wraps the text in the \makecell LaTeX command
wrap_text <- function(text, width = 30) {
  paste0("\\makecell{", stringr::str_wrap(text, width = width), "}")
}

# Apply wrap_text() to the desired columns (e.g., 'column_name')
select_sig_prot_AD_I_II$Protein_name <- sapply(select_sig_prot_AD_I_II$Protein_name, wrap_text)

# Create the LaTeX table and add a caption
latex_table <- select_sig_prot_AD_I_II %>%
  kable(format = "latex", 
        col.names = c("Gene", "Uniprot", "Protein Name", 
                      "Log2 Fold Change (AD I-II vs Control)", 
                      "p-value (AD I-II vs Control)"), 
        align = "c", booktabs = TRUE, escape = FALSE,
        caption = "Significant Proteins") %>%
  kable_styling(latex_options = "scale_down", full_width = FALSE)

# Save the LaTeX code to a .tex file
sink("latex_tab_AD_I_II.tex")
cat(latex_table, sep = "\n")
sink()
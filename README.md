# BIEN3320 Project

This repository contains BIEN3320 team project work for proteomics/phosphoproteomics analysis in Alzheimer's disease, including data processing, volcano-plot analysis, and supporting project deliverables.

## Repository structure

- `code/scripts/` — main R scripts used for data cleaning and visualization
  - `csv_VALUE_error_processing.R`: removes `NaN` / `#VALUE!` rows from phosphoprotein input data
  - `volcano_protein.R`: protein-level differential expression filtering and volcano plots
  - `volcano_psite.R`: phosphosite-level differential expression filtering and volcano plots
  - `hist_box_violin.R`: histogram, boxplot, and violin-plot exploration
- `processed_data/` — input and processed CSV files
- `figures_tables/` — generated figures/tables
- `ferrer2021_data/` — reference source data
- `gpt4_pipeline/` — step-by-step notes for a broader R analysis workflow
- `submissions/`, `proposals/` — course project artifacts

## Requirements

- R (recommended: R 4.2+)
- R packages used by scripts:
  - `tidyverse`
  - `BiocManager`
  - `EnhancedVolcano`

Install packages from an R session if needed:

```r
install.packages("tidyverse")
install.packages("BiocManager")
BiocManager::install("EnhancedVolcano")
```

## Running the analysis scripts

From the repository root directory, run scripts with `Rscript`:

```bash
Rscript code/scripts/csv_VALUE_error_processing.R
Rscript code/scripts/volcano_protein.R
Rscript code/scripts/volcano_psite.R
Rscript code/scripts/hist_box_violin.R
```

> Note: `volcano_protein.R` and `volcano_psite.R` currently contain a hardcoded `setwd(...)`. Update or remove that line so it points to your local `processed_data/` folder before running.

## Outputs

Typical outputs include:

- filtered/significant CSV files written by scripts (for example, `sig_protein_*.csv`, `sig_psite_*.csv`)
- volcano plots and exploratory visualizations
- derived files in `processed_data/` and `figures_tables/`

## Additional context

See `Team_Project_Briefing-2023.pdf` for project scope and `gpt4_pipeline/step1.txt` to `step7.txt` for pipeline-style analysis notes.

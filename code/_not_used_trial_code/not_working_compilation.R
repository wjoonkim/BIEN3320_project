#install_missing_bioconductor_packages("edgeR") # not suitable for z-score transformed data
#install_missing_bioconductor_packages("limma") # didn't work

#library(edgeR) # not suitable for z-score transformed data
#library(limma) # didn't work

# ----- Only with raw counts ----- #
# ==============================
# === Data Preprocessing =======
# ==============================

# Assuming expression_matrix is a matrix of raw counts with rows as proteins and columns as samples

# Create a group vector indicating the condition of each sample
# Adjust this vector to match the number of samples and the corresponding conditions
group <- factor(c("AD", "AD", "AD", "AD", "Control", "Control", "Control", "Control", "Control"))

# Create a DGEList object (edgeR)
dge <- DGEList(counts = expression_matrix, group = group)

# Normalize the library sizes (edgeR)
dge <- calcNormFactors(dge)

# Calculate CPM (Counts Per Million) values for each sample (edgeR)
cpm_matrix <- cpm(dge)

# Filter out lowly expressed proteins (edgeR)
min_cpm <- 1
keep <- rowSums(cpm_matrix >= min_cpm) >= 2
filtered_dge <- dge[keep,]

# Estimate the dispersion (edgeR)
filtered_dge <- estimateDisp(filtered_dge)

# Perform exact test for differential expression (edgeR)
et <- exactTest(filtered_dge)

# Get the results table (edgeR)
de_results <- topTags(et, n = Inf)

# Filter the differentially expressed proteins using an adjusted p-value threshold of 0.05
de_proteins <- de_results[de_results$FDR <= 0.05,]

# Print the differentially expressed proteins
print(de_proteins)
# -------------------------------- #

# ----- doesn't work ----- #
# ==========================
# === Data Preprocessing ===
# ==========================

# Assuming expression_matrix is a matrix of z-score transformed data with rows as proteins and columns as samples

# Create a group vector indicating the condition of each sample
# Adjust this vector to match the number of samples and the corresponding conditions
group <- factor(c(
  rep("AD_I_II", 4),
  rep("AD_III_IV", 5),
  rep("AD_V_VI", 5),
  rep("Control", 5)
))

# Create the design matrix
design <- model.matrix(~0 + group)

# Assign column names to the design matrix
colnames(design) <- levels(group)

# ========================================
# === Differential Expression Analysis === 
# ========================================

# Perform differential expression analysis
contrast_matrix <- makeContrasts(
  AD_I_II_vs_Control = AD_I_II - Control,
  AD_III_IV_vs_Control = AD_III_IV - Control,
  AD_V_VI_vs_Control = AD_V_VI - Control,
  levels = design
)
fit_contrasts <- contrasts.fit(fit, contrast_matrix)
fit_ebayes <- eBayes(fit_contrasts)

# Get the results table for each contrast
de_results_AD_I_II_vs_Control <- topTable(fit_ebayes, n = Inf, coef = "AD_I_II_vs_Control")
de_results_AD_III_IV_vs_Control <- topTable(fit_ebayes, n = Inf, coef = "AD_III_IV_vs_Control")
de_results_AD_V_VI_vs_Control <- topTable(fit_ebayes, n = Inf, coef = "AD_V_VI_vs_Control")

# Filter the differentially expressed proteins using an adjusted p-value threshold of 0.05
de_proteins_AD_I_II_vs_Control <- de_results_AD_I_II_vs_Control[de_results_AD_I_II_vs_Control$adj.P.Val <= 0.05,]
de_proteins_AD_III_IV_vs_Control <- de_results_AD_III_IV_vs_Control[de_results_AD_III_IV_vs_Control$adj.P.Val <= 0.05,]
de_proteins_AD_V_VI_vs_Control <- de_results_AD_V_VI_vs_Control[de_results_AD_V_VI_vs_Control$adj.P.Val <= 0.05,]

# Print the differentially expressed proteins
print(de_proteins_AD_I_II_vs_Control)
print(de_proteins_AD_III_IV_vs_Control)
print(de_proteins_AD_V_VI_vs_Control)
# ------------------------ #


# don't need for this study #
# ===============================
# === Hierarchical Clustering ===
# ===============================

# Calculate the z-scores for the filtered count matrix
z_score_matrix <- t(scale(t(filtered_dge$counts)))

# Perform hierarchical clustering on the z-score matrix
# Compute the distance matrix using the Euclidean distance
dist_matrix <- dist(z_score_matrix)

# Perform hierarchical clustering using the complete linkage method
hc <- hclust(dist_matrix, method = "complete")

# Plot the hierarchical clustering dendrogram
plot(hc)

# Create a heatmap of the z-score matrix, with clustering (pheatmap)
pheatmap(z_score_matrix,
         clustering_distance_rows = dist_matrix,
         clustering_distance_cols = dist_matrix,
         clustering_method = "complete")


# just do it in g:Profiler #
# ======================================
# === Functional Enrichment Analysis ===
# ======================================

# Prepare gene list for functional enrichment analysis
# Convert protein IDs to gene symbols if necessary
# Select the gene symbols of differentially expressed proteins
de_gene_symbols <- rownames(de_proteins)

# Perform functional enrichment analysis using clusterProfiler
# Adjust the org.xx.eg.db according to your organism (e.g., org.Hs.eg.db for human)
enrich_result <- enrichGO(de_gene_symbols,
                          OrgDb = org.Xx.eg.db,
                          ont = "BP",
                          pAdjustMethod = "BH",
                          pvalueCutoff = 0.05,
                          qvalueCutoff = 0.2)

# Print the enriched GO terms
print(enrich_result)

# Plot the enriched GO terms as a barplot (clusterProfiler)
barplot(enrich_result, showCategory = 10)

# Plot the enriched GO terms as a dot plot (clusterProfiler)
dotplot(enrich_result, showCategory = 10)
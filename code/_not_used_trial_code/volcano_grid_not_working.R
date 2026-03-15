if (!require("grid", quietly = TRUE)) {
  install.packages("grid")
}

if (!require("gridExtra", quietly = TRUE)) {
  install.packages("gridExtra")
}

library(grid)
library(gridExtra)

# Create a list of plot objects
plots <- list(protein_volcano_AD_I_II, psite_volcano_AD_I_II, 
              protein_volcano_AD_III_IV, psite_volcano_AD_III_IV, 
              protein_volcano_AD_V_VI, psite_volcano_AD_V_VI)

# Create a list of labels
labels <- c("A", "B", "C", "D", "E", "F")

# Create a list of textGrob objects for the labels
label_grobs <- lapply(labels, function(label) {
  textGrob(label, x=unit(0, "npc"), y=unit(1, "npc"), just=c("left", "top"), 
           gp=gpar(fontsize=12, fontface="bold"))
})

# Arrange the plots and labels in a grid
grid_arrange <- function(...) {
  do.call(grid.arrange, c(list(nrow = 3, ncol = 2), list(...)))
}

num_plots <- length(plots)
nrow <- 3 # three rows
ncol <- num_plots %/% nrow + ifelse(num_plots %% nrow > 0, 1, 0) # calculate number of columns

grid_list <- vector("list", length = num_plots)

for (i in 1:num_plots) {
  # Arrange each plot and its corresponding label
  grid_list[[i]] <- arrangeGrob(label_grobs[[i]], plots[[i]], ncol = 1, heights = c(0.1, 0.9))
}

# Check that all objects in grid_list are grobs
for (i in seq_along(grid_list)) {
  if (!is.grob(grid_list[[i]])) {
    cat("Object at index", i, "is not a grob.\n")
  }
}

# Remove any non-grob objects from grid_list
grid_list <- grid_list[sapply(grid_list, is.grob)]

# Arrange the plots and labels in a grid
grid_arrange(grid_list)
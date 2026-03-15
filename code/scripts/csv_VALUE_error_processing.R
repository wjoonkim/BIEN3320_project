# Read in the raw data from the CSV file
phosphoprotein_data <- read.csv("EC_Quantified_Phosphoprotein.csv", header = TRUE) 

# Identify columns with (NaN or) #VALUE! errors
problem_cols <- c("p_AD_I_II_Control", "p_AD_III_IV_Control", "p_AD_V_VI_Control")
problem_rows <- apply(phosphoprotein_data[, problem_cols], 1, function(x) any(is.nan(x) | x == "#VALUE!"))

# Remove rows with NaN or #VALUE! errors from relevant columns
phosphoprotein_data_clean <- phosphoprotein_data[!problem_rows,]

# Write the clean data to a new CSV file
write.csv(phosphoprotein_data_clean, file = "EC_Quantified_Phosphoprotein_clean.csv", row.names = FALSE)

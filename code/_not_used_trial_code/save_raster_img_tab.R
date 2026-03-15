install.packages("magick")

library(magick)

# Save your gt tables as individual image files (PNG format) using the gtsave() function
gt::gtsave(table1, filename = "table1.png")
gt::gtsave(table2, filename = "table2.png")

# Read the saved image files with the magick package's image_read() function
img1 <- magick::image_read("table1.png")
img2 <- magick::image_read("table2.png")

# Combine the images vertically using the image_append() function
combined_images <- magick::image_append(c(img1, img2), stack = TRUE)

# Save the combined images as a single PDF file using the image_write() function
magick::image_write(combined_images, path = "combined_tables.pdf", format = "pdf")


# Check if the 'httr' package is installed
if (!require(httr)) {
  # Install the 'httr' package if it's not installed
  install.packages("httr")
  # Load the'httr' package after installing
  library(httr)
}

# Set the base URL for the ProteomeXchange API
base_url <- "http://www.proteomexchange.org/cgi/GetDataset"

# Replace 'PXID' with the ProteomeXchange dataset identifier (e.g., PXD000001)
px_id <- "PXID"

# Set the output format (txt or csv)
output_format <- "txt"

# Create the API request URL
request_url <- paste0(base_url, "?ID=", px_id, "&format=", output_format)

# Send the request and get the response
response <- GET(request_url)

# Check if the request was successful
if (status_code(response) == 200) {
  # Save the content to a file
  writeLines(content(response, "text"), paste0(px_id, ".", output_format))
} else {
  cat("Failed to retrieve data. Status code:", status_code(response), "\n")
}
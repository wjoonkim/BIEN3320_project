# generate a code that creates beautiful visualisations of the protein-protein interaction network in Alzheimer's disease
# the code is based on the R package 'igraph' and the 'ggraph' package

# load the packages
library(igraph)
library(ggraph)

# load the data
data <- read.csv("data.csv", header = TRUE, sep = ";")

# create a graph object
g <- graph.data.frame(data, directed = TRUE)

# create a visualisation
ggraph(g, layout = "kk") + 
  geom_edge_link(aes(edge_alpha = weight), show.legend = FALSE) + 
  geom_node_point(aes(size = degree), color = "black", show.legend = FALSE) + 
  geom_node_text(aes(label = name), repel = TRUE, size = 3) + 
  theme_void()

# save the visualisation
ggsave("network.png", width = 20, height = 20, units = "cm") 
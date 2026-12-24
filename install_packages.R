# Run once in R or RStudio to install project dependencies.
packages <- c("tidyverse", "readxl", "treemapify", "ggplot2", "scales", "knitr", "rmarkdown")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")

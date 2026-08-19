# load packages
library(dada2); packageVersion("dada2")

# Get arguments from command line
args <- commandArgs(trailingOnly=TRUE)

filepath_errors <- args[1]
filepath_filtered <- args[2]
dada_out <- args[3]

load(filepath_errors)
load(filepath_filtered)

if (exists("errors_fw")){errors <- errors_fw}
if (exists("errors_rv")){errors <- errors_rv}

if (exists("filtered_fw")){filtered <- filtered_fw}
if (exists("filtered_rv")){filtered <- filtered_rv}

dada <- dada(filtered, err = errors, pool = TRUE, multithread = TRUE)

save(dada, file = dada_out)

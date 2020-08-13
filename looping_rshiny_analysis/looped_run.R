```{r}
library(rmarkdown)
library(broom)
source("/home/jboom/Temp/looped_DEG/de.R")
source("/home/jboom/Temp/looped_DEG/markdown.R")
source("/home/jboom/Temp/looped_DEG/de_plots.R")

data_counts <- read.table("/home/jboom/Temp/looped_DEG/all_samples.fragments_per_gene.gz", row.names="feature", header=T, check.names=F, sep="\t")
data_annotation <- read.table("/home/jboom/Temp/looped_DEG/annotation.tsv", row.names="feature", header=T, check.names=F, sep="\t")

designs <- list(list(design="/home/jboom/Temp/looped_DEG/C22_HE_3w5w.csv", matrix_v1="5w", matrix_v2="3w", name="C22_HE_3w5w"))#,
#	            list(design="/home/jboom/Temp/looped_DEG/C22_HE_7w9w.csv", matrix_v1="9w", matrix_v2="7w", name="C22_HE_7w9w"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_WT_3w5w.csv", matrix_v1="5w", matrix_v2="3w", name="C22_WT_3w5w"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_WT_7w9w.csv", matrix_v1="9w", matrix_v2="7w", name="C22_WT_7w9w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_HE_3w5w.csv", matrix_v1="5w", matrix_v2="3w", name="C3_HE_3w5w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_HE_7w9w.csv", matrix_v1="9w", matrix_v2="7w", name="C3_HE_7w9w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_WT_3w5w.csv", matrix_v1="5w", matrix_v2="3w", name="C3_WT_3w5w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_WT_7w9w.csv", matrix_v1="9w", matrix_v2="7w", name="C3_WT_7w9w"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_HE_5w7w.csv", matrix_v1="7w", matrix_v2="5w", name="C22_HE_5w7w"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_HE_9wvw.csv", matrix_v1="vw", matrix_v2="9w", name="C22_HE_9wvw"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_WT_5w7w.csv", matrix_v1="7w", matrix_v2="5w", name="C22_WT_5w7w"),
#                list(design="/home/jboom/Temp/looped_DEG/C22_WT_9wvw.csv", matrix_v1="vw", matrix_v2="9w", name="C22_WT_9wvw"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_HE_5w7w.csv", matrix_v1="7w", matrix_v2="5w", name="C3_HE_5w7w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_HE_9wvw.csv", matrix_v1="vw", matrix_v2="9w", name="C3_HE_9wvw"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_WT_5w7w.csv", matrix_v1="7w", matrix_v2="5w", name="C3_WT_5w7w"),
#                list(design="/home/jboom/Temp/looped_DEG/C3_WT_9wvw.csv", matrix_v1="vw", matrix_v2="9w", name="C3_WT_9wvw")
#)

for (comp in designs) {
    dir.create("/home/jboom/Temp/looped_DEG/", comp$name)
    data_samples <- read.csv(comp$design, row.names="sample", header=T, check.names=F)

    render("/home/jboom/Temp/looped_DEG/analysisEdgeR.Rmd", knit_root_dir="/home/jboom/Temp/looped_DEG/", comp$name, 
        output_file=paste0("/home/jboom/Temp/looped_DEG/", comp$name, "/", comp$name, ".html"),
        params=list(
            data_samples=data_samples,
            data_counts=data_counts,
            data_annotation=data_annotation,
            setGeneName="symbol",
            cpm_value=1,
            excluded_samples=NULL,
            design_base="age",
            design_value=NULL,
            matrix_v1=comp$matrix_v1,
            matrix_v2=comp$matrix_v2,
            alpha=0.05),
        envir=.GlobalEnv)
    load(paste0("/home/jboom/Temp/looped_DEG/", comp$name, "/analysis.RData"))
    write.csv(deTab, file=paste0("/home/jboom/Temp/looped_DEG/", comp$name, "/deTab.csv"))
}
```
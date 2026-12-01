# Internship LUMC projects project-342-drosophila-time-course
This folder holds `time-course/`, five R Markdown files that fit edgeR
time-course models. `time-course-edger-default.rmd` downloads the
`modencodefly` count and phenotype tables and stops after the quasi-likelihood
fit. The other four files read three input tables, select one cell line and
one `DOX` induction group, fit the model and run F-tests.

The folder name refers to Drosophila, and `time-course-edger-default.rmd` maps
FlyBase IDs with `org.Dm.eg.db`. The files do not say which organism or
experiment the three input tables of the other four files describe, what
`DOX` stands for or what the cell lines are. The hand-set `age` values (0, 7,
10 and 13) have no stated unit, but two files call a prepended row
`zero_days_row`.

## Script Overview
Script                                                                           | Purpose
-------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------
[time-course-edger-default.rmd](time-course/time-course-edger-default.rmd)       | Fit an edgeR time-course model to the<br>`modencodefly` counts, without F-tests.
[time-course-min-dox-treated.rmd](time-course/time-course-min-dox-treated.rmd)   | Fit a time-course model with F-tests for the<br>`min_DOX` samples of `HEM-pIND-NRAS-Q61R`.
[time-course-min-dox-wt.rmd](time-course/time-course-min-dox-wt.rmd)             | Fit a time-course model with F-tests for the<br>`min_DOX` samples of `HEM-pIND-NRAS-wt`.
[time-course-plus-dox-treated.rmd](time-course/time-course-plus-dox-treated.rmd) | Fit a time-course model with F-tests for the<br>`plus_DOX` samples of `HEM-pIND-NRAS-Q61R`.
[time-course-plus-dox-wt.rmd](time-course/time-course-plus-dox-wt.rmd)           | Fit a time-course model with F-tests for the<br>`plus_DOX` samples of `HEM-pIND-NRAS-wt`.

## Requirements And Usage
All five files need R with `edgeR`, `org.Dm.eg.db`, `splines`, `tidyverse`,
`reshape2`, `RColorBrewer`, `data.table`, `gtools`, `stringr` and `ggplot2`.
The notes chunk at the end of each file lists the commands for installing
`org.Dm.eg.db`, `tidyverse` and `gtools`:
```r
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
BiocManager::install("org.Dm.eg.db")
install.packages("tidyverse")
install.packages("gtools")
```

Each file is set up to render `md_document` and `html_document` output with a
table of contents. None of them writes an output file of its own.

`time-course-edger-default.rmd` needs network access, because it reads both
tables from the web. Its chunks do the following:
1. Read `modencodefly_count_table.txt` and `modencodefly_phenodata.txt` from
   `http://bowtie-bio.sourceforge.net/recount`, and sum the counts of the
   samples that share a `stage` with `sumTechReps`.
2. Build a `DGEList` from the first 12 pooled columns, grouped as the time
   points 2 to 24 hours in steps of two hours.
3. Map FlyBase IDs to gene symbols with `org.Dm.eg.db`, drop the IDs without
   a symbol, filter lowly expressed genes with `filterByExpr`, apply TMM
   normalisation and draw an MDS plot.
4. Build a design matrix with `poly(Hours, degree=3)`, estimate and plot the
   dispersion (`estimateDisp`, `plotBCV`), then fit the model with
   `glmQLFit(robust=TRUE)` and plot the result with `plotQLDisp`.

The four `DOX` files share one structure. Their chunks do the following:
1. Read `all_samples.fragments_per_gene`, `annotation.tsv.gz` (columns
   `feature` and `geneName`) and `design_matrix.csv` (columns `sample`,
   `cell_line`, `induction_DOX` and `timepoint`) from absolute paths on the
   original system, and replace `-` with `.` in the sample names of the design
   table.
2. Select the samples of one cell line (`HEM-pIND-NRAS-Q61R` or
   `HEM-pIND-NRAS-wt`) and one induction group (`min_DOX` or `plus_DOX`),
   and build a `DGEList` grouped by `timepoint`.
3. Take the gene names from the annotation table, drop the genes whose name
   is `NA`, filter lowly expressed genes with `filterByExpr` and apply TMM
   normalisation.
4. Set `age <- c(0, 7, 10, 13)` by hand, draw an MDS plot and build a design
   matrix with `poly(age, degree = 2)`.
5. Estimate the dispersion (the `plotBCV` call is commented out), fit
   `glmQLFit` with `robust = TRUE` and run `glmQLFTest` with `coef=2:3`.
6. List the top genes with `topTags(n = 30)`, summarise `decideTests` and plot
   the observed and fitted log-CPM values of the first genes in the top table.

Apart from the cell line and the induction group, the four `DOX` files differ
in the following points:
- `time-course-plus-dox-treated.rmd` and `time-course-plus-dox-wt.rmd` store
  the first row of the selected cell line as `zero_days_row` and add it in
  front of the `plus_DOX` rows. The two `min-dox` files do not.
- The plot loop covers the first 7, 13, 20 and 20 genes of the top table in
  `time-course-min-dox-treated.rmd`, `time-course-min-dox-wt.rmd`,
  `time-course-plus-dox-treated.rmd` and `time-course-plus-dox-wt.rmd`.
- `time-course-min-dox-wt.rmd` also passes `p.value = 0.1` to `topTags` and
  `decideTests`. The other three files do not.

## Notes
- The three input tables of the four `DOX` files are not part of the
  repository, so those files are a record of the work rather than something
  that renders in place.
- The four `DOX` files load `org.Dm.eg.db` but do not use it. They take the
  gene names from `annotation.tsv.gz`.
- The notes chunk of `time-course-edger-default.rmd` lists the
  [edgeR User's Guide](https://www.bioconductor.org/packages/release/bioc/vignettes/edgeR/inst/doc/edgeRUsersGuide.pdf).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
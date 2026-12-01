# Internship LUMC projects project-369-count-annotation
This folder holds two R Markdown files of project 369, each in a folder of
the same name. `annotate-raw-counts.rmd` joins two count tables with a gene
annotation table and writes four tables. `check-fold-change-manually.rmd`
loads a count table into `edgeR` and calls `filterByExpr`, but the line that
applies the filter uses a variable that is never assigned.

The folder name `count-annotation` matches the first file. The second file
computes no fold change, and the files do not say what it was meant to check.

## Script Overview
Script                                                                                      | Purpose
------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------
[annotate-raw-counts.rmd](annotate-raw-counts/annotate-raw-counts.rmd)                      | Join two count tables with a gene annotation<br>and write each one with all genes and with<br>protein-coding genes only.
[check-fold-change-manually.rmd](check-fold-change-manually/check-fold-change-manually.rmd) | Build an `edgeR` `DGEList` from a count<br>table, call `filterByExpr` and subset with<br>`keep`, which is never assigned.

## Requirements And Usage
Both files need R. `annotate-raw-counts.rmd` loads `tidyverse` and `dplyr`.
`check-fold-change-manually.rmd` loads `data.table`, `tidyverse`, `limma` and
`edgeR`. The files keep the absolute paths they had when they were run. The
paths lie in the home directory `/home/jboom/`, one of the path roots
described in [hpc.md](../../docs/hpc.md).

`annotate-raw-counts.rmd` runs these steps:

1. Read the count tables `104416_all_samples.fragments_per_gene.tsv` and
   `american_all_samples.fragments_per_gene.tsv` and the annotation table
   `gene_annotation.tsv`, whose three columns are renamed `feature`,
   `gene_name` and `gene_biotype`.
2. Join each count table with the annotation by `feature` and keep the rows
   with the biotype `protein_coding` as a second table.
3. Remove two columns by position from the full table and from the
   protein-coding table: 38 and 39 for 104416, and 43 and 44 for american.
4. Remove the samples `S_104416.001.003` and `S_104416.001.024` from the
   protein-coding table of 104416. The same step for the full table is
   commented out.
5. Write the four tables as tab-separated files named
   `annotated_raw_counts_*.tsv`.

`check-fold-change-manually.rmd` reads `all_samples.fragments_per_gene.tsv`
and uses its first column as the row names of a count matrix. It creates a
`DGEList` with `edgeR` and stores the result of `filterByExpr` as
`genes_to_keep`. The next line subsets the `DGEList` with `keep`, which is
never assigned, so the step fails as written. The chunk is headed "Try
stuff".

## Notes
- The folder holds neither the input tables nor the four tables that
  `annotate-raw-counts.rmd` writes.
- The files do not say what the `american` table is, which columns the
  positions 38 and 39 and 43 and 44 refer to, or why the two samples are
  removed.
- `check-fold-change-manually.rmd` stores the result of `filterByExpr` as
  `genes_to_keep` but subsets the `DGEList` with `keep`. See Script Review in
  [TODO.md](../../TODO.md).
- The notes block at the end of `check-fold-change-manually.rmd` pairs the
  gene names `ADAMTS5` and `IL11` with the identifiers `ENSG00000154736` and
  `ENSG00000095752`. The file does not say why it lists them.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
# Internship LUMC projects project-335-hrd-expression-correlation
This folder holds three files that relate the FPKM expression of genes to an
HRD score per sample. A Python script corrects the sample names in the HRD
score table, an R Markdown file calculates the Pearson correlation between the
expression of every gene and the HRD score, and a shell script runs the Python
script as a Slurm job.

The files do not say what HRD stands for or where the FPKM count table and
the HRD score table come from. The sample names in the notes of
`fix-sample-names.py` start with `TCGA`.

## Script Overview
Script                                             | Purpose
-------------------------------------------------- | ------------------------------------------------------------------------------------------
[fix-sample-names.py](fix-sample-names.py)         | Correct the sample names in an HRD score<br>table using the names in a count table.
[project-335-pearson.rmd](project-335-pearson.rmd) | Calculate the Pearson correlation between<br>FPKM expression and HRD score for every gene.
[run-python.sh](run-python.sh)                     | Run the sample-name script as a Slurm job<br>on the HRD score and FPKM count tables.

## Requirements And Usage
`fix-sample-names.py` needs Python with pandas. Both input files are
tab-delimited. The HRD score table (`-i`/`--input`) needs the columns `sample`
and `HRD`, and the count table (`-c`/`--count`) needs an `Ensembl_ID` column
plus one column per sample. The script removes the last character of each
count table sample name, looks the sample up in the HRD score table and writes
the full sample name and its score to `new_hrd_file.tbl` in the working
directory, with the columns `Sample` and `HRD`.

`run-python.sh` is a Slurm script with `--mem=25G`, one CPU, a time limit of
120 hours and the partitions `all,highmem`. It runs the Python script with the
input files `HRD_scores.txt` and `FPKM_CountTable.tsv`, which are not part of
the repository.

`project-335-pearson.rmd` needs R with `xml2`, `httr`, `rvest`, `ggplot2`,
`tidyverse`, `ggpubr` and `dplyr`. Comments in the file name the system
packages `libxml2-dev`, `libssl-dev` and `libcurl4-openssl-dev`. Its chunks do
the following:
1. Read the FPKM count table, the HRD score table and a fixed HRD table
   (`newHRDfileWithPoints.tbl`), and remove the rows of the fixed table that
   hold `NA`.
2. Average six pairs of duplicated samples, and keep the FPKM samples that
   are in the fixed HRD table.
3. Calculate the Pearson correlation between the FPKM values of every gene
   and the HRD scores, add gene names from
   `gencode.v22.annotation.gene.probeMap` and write `table_PC.csv`.
4. Write `FPKM_HRD_Sample.csv` with the FPKM values of nine genes (`MRE11A`,
   `RBBP8`, `EXO1`, `BLM`, `DNA2`, `POLQ`, `RAD52`, `LIG4` and `RAD51`) and
   a row with the HRD score of each sample.
5. Check the correlation of three genes by hand, then calculate and plot the
   correlation between the two samples of each duplicated pair. The PDF
   output of these plots is commented out.

## Notes
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See [HPC.md](../../docs/HPC.md).
- `run-python.sh` calls the Python script under a different name and path than
  the file `fix-sample-names.py` in this folder.
- The R Markdown file reads the fixed HRD table as `newHRDfileWithPoints.tbl`,
  but `fix-sample-names.py` writes `new_hrd_file.tbl`. The files do not record
  how `newHRDfileWithPoints.tbl` was made.
- The notes in `fix-sample-names.py` record 1236 sample names in the HRD score
  table, 1217 in the FPKM count table, 26 HRD samples missing from the count
  table, one count table sample missing from the HRD score table and six
  duplicated samples.
- The loop that calculates the correlations runs over the fixed row numbers
  `1:60483`, not over the number of rows in the table.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
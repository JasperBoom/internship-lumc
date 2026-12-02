# Internship LUMC projects project-357-glycorna-vered
This folder holds one R Markdown file of project 357. The file joins three
HTSeq count tables with gene annotation tables and calculates FPKM and CPM
values. The count tables are named for an RNA-seq pipeline, a small RNA
pipeline and an RNA-seq pipeline with deduplication.

The folder name carries the topic word `glycorna` and the name Vered. The
file does not describe the biological question or the samples. It names only
the sample columns `RPI2`, `RPI4` to `RPI7` and `RPI9` to `RPI11`, plus an
`Undetermined` column.

## File Overview
File                                                                   | Purpose
---------------------------------------------------------------------- | -----------------------------------------------------------------------------------------------------
[combine-annotation-and-counts.rmd](combine-annotation-and-counts.rmd) | Join three HTSeq count tables with gene<br>annotation, then write raw counts, FPKM<br>and CPM tables.

## Requirements And Usage
The file needs R with the packages `edgeR`, `tidyverse` and `data.table`. A
comment at the end shows how to install `edgeR` with `BiocManager`. The YAML
header asks for Markdown and HTML output, both with a table of contents.

The file reads three count tables and two annotation tables from absolute
paths under `/exports/sasc/`. It then runs these steps:

1. Join the RNA-seq tables with the annotation table `v102` and the small
   RNA table with the annotation table `v100`, by the `feature` column.
2. Remove the five HTSeq summary rows at the end of each table before the
   FPKM and CPM calculations. The raw counts files keep these rows.
3. Calculate FPKM for each sample from the raw count, the exon length and
   the library size. The library size is the sum of the assigned reads and
   the `__no_feature`, `__ambiguous` and `__alignment_not_unique` counts. In
   the chunk for the table with deduplication, those three counts come from
   the table without deduplication.
4. Calculate CPM with `edgeR` for the RNA-seq table with deduplication.
5. Write the raw counts, the FPKM values and the CPM values as CSV files
   (`raw_counts_*.csv`, `fpkm_*.csv` and `cpm_*.csv`) to the working
   directory.

The file sets no Conda environment or Slurm options; it has only absolute
input paths on the HPC. The scripts keep the absolute HPC paths, Conda
environments and Slurm settings they had when they were run, so they are a
record of the work rather than commands that run in place. See
[HPC.md](../../docs/HPC.md).

## Notes
- The annotation tables are named only `v100` and `v102`; the file does not
  say which annotation they come from.
- The folder holds neither the input tables nor the CSV files that the file
  writes.
- The library sizes of the table with deduplication combine the assigned reads
  of that table with the summary counts of the table without deduplication.
  See Script Review in [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
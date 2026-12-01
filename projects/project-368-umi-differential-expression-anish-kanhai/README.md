# Internship LUMC projects project-368-umi-differential-expression-anish-kanhai
This folder holds the files of project 368. The `data/` folder has a script
that downloads the files of project 104350 and a script that moves UMI
sequences into read headers with `umi_tools`. The `dge/` folder has an R
Markdown file for differential expression analysis with the `dgeAnalysis` app
and three CSV tables of DE genes.

The number 104350 links the files. It is the `gsport` project number in
`download.sh`, part of the folder names in `fix-umi-headers.sh` and part of
the sample names in `run-dge-analysis-app.rmd`. The files do not show how the
reads with UMI headers led to the tables that the R Markdown file reads from a
`01_biowdl_rnaseq` folder under `/exports/sasc/`. The files that produced
those tables are not part of this folder.

## Script Overview
Script                                                   | Folder         | Purpose
-------------------------------------------------------- | -------------- | ------------------------------------------------------------------------------------------
[download.sh](data/download.sh)                          | [data/](data/) | Call `gsport` for project 104350 (see Notes<br>on the options `-a` and `-t`).
[fix-umi-headers.sh](data/fix-umi-headers.sh)            | [data/](data/) | Move a 7-base UMI from R2 into the headers<br>of R1 and R3 reads with `umi_tools extract`.
[run-dge-analysis-app.rmd](dge/run-dge-analysis-app.rmd) | [dge/](dge/)   | Start the `dgeAnalysis` app, add CPM and fold<br>change to DE tables and calculate FPKM.

## File Overview
File                                                                                                           | Purpose
-------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------
[de-genes-only-treated-vs-untreated-plus-cpm-fc.csv](dge/de-genes-only-treated-vs-untreated-plus-cpm-fc.csv)   | List 81 DE genes of the<br>treated vs untreated<br>comparison.
[de-genes-only-treated-vs-wildtype-plus-cpm-fc.csv](dge/de-genes-only-treated-vs-wildtype-plus-cpm-fc.csv)     | List 6,236 DE genes of the<br>treated vs wildtype<br>comparison.
[de-genes-only-untreated-vs-wildtype-plus-cpm-fc.csv](dge/de-genes-only-untreated-vs-wildtype-plus-cpm-fc.csv) | List 6,807 DE genes of the<br>untreated vs wildtype<br>comparison.

## Requirements And Usage
`download.sh` runs `gsport`. Its comments install `gsport` with `pip` in a
Conda environment of the same name with Python 3.8. The script asks Slurm for
40G of memory, 6 CPUs and 400 hours on the partitions `all`, `highmem` and
`short`. The script's `gsport` call is written with `-p 104350` (project
number), `-a` (all files) and `-t 5` (number of threads); see the Notes.

`fix-umi-headers.sh` activates the Conda environment `umi` from a Miniconda
installation on the HPC. For each R1 file in `data/104350` it submits two
`sbatch --wrap` jobs named `UMI_TO_HEADERS`. Each job runs `umi_tools extract`
with the pattern `NNNNNNN`. It reads the R2 file together with the R1 file or
the R3 file and writes the R1 or R3 reads to `data/104350_UMI`. The jobs ask
for 24 hours, 1 CPU and 15G of memory and write their logs to
`data/104350_LOGS`.

`run-dge-analysis-app.rmd` needs R and runs these steps:

1. Install the packages that are missing, among them `shiny`, `edgeR`,
   `limma`, `DESeq2`, `SummarizedExperiment`, `gprofiler2` and `igraph`.
   Install the `dgeAnalysis` app from the GitHub repository `LUMC/dgeAnalysis`.
2. Start the app with `dgeAnalysis::startApp()`.
3. Read six differential expression tables from a `shiny/share` folder. Each
   of the comparisons treated vs untreated, treated vs wildtype and untreated
   vs wildtype has one table of DE genes only and one full table.
4. Add the columns `avgCPM` and `avgFC`, which are 2 to the power of
   `avgLog2CPM` and `avgLog2FC`, and write the six tables as CSV files.
5. Calculate FPKM for the 32 samples `S_104350.001.001R` to
   `S_104350.001.032` from the raw HTSeq counts in `raw_counts.tsv` and the
   exon lengths in `annotation.tsv`, and write `fpkm.csv`. The library size is
   the sum of the assigned reads and the `__no_feature`, `__ambiguous` and
   `__alignment_not_unique` counts.

The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work
rather than commands that run in place. See [hpc.md](../../docs/hpc.md).

## Notes
- In `download.sh` each comment follows a backslash and a space, which does
  not continue the line. `gsport` receives `-p 104350` and the comment words,
  and the lines with `-a` and `-t 5` run as separate commands that fail. See
  Script Review in [TODO.md](../../TODO.md).
- The three CSV files are the tables of DE genes only, with the columns
  `avgCPM` and `avgFC` that the R Markdown file adds. The three full tables
  and `fpkm.csv` that it also writes are not in the folder, and neither are
  the input tables that it reads.
- Each CSV file has 19 columns, among them `feature`, `geneName`,
  `avgLog2CPM`, `avgLog2FC`, `P.Value`, `FDR` and `DE`. Every row has an `FDR`
  below 0.05 and a `DE` value of -1 or 1. The `feature` values start with
  `ENSMUSG`.
- The files do not say what treated, untreated and wildtype stand for, which
  samples belong to which group, what the `DE` values -1 and 1 mean, or why
  only the first five of the 32 sample names end in `R`.
- The files do not show what `gsport` is or where it stores the files that it
  downloads.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
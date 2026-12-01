# Internship LUMC projects project-328-count-tables
This folder holds `combine-count-tables/`, one R Markdown file that joins
samples from two tables of fragments per gene into one CSV file. A heading in
the file speaks of "correctly counted" samples, and its variable names say
`correct_stranding`.

## Script Overview
Script                                                                    | Purpose
------------------------------------------------------------------------- | -------------------------------------------------------------------------------
[combine-count-tables.rmd](combine-count-tables/combine-count-tables.rmd) | Combine the correctly counted samples of two<br>count tables into one CSV file.

## Requirements And Usage
The file needs R with `data.table` and `tidyverse`. It is set up to render
`md_document` and `html_document` output with a table of contents. Its chunks
do the following:
1. Read `all_samples.fragments_per_gene_FR` and
   `all_samples.fragments_per_gene_RF`, both tab-delimited with a header.
2. Keep `feature` and the 24 samples `ARH1_S1` to `ARH24_S24` from the FR
   table, and `feature` and `ARH25_S25` from the RF table.
3. Join the two selections on `feature` with `left_join`.
4. Write `all_samples.fragments_per_gene_corrected.csv` to the working
   directory.

## Notes
- The file does not explain what FR and RF stand for, what the `ARH` samples
  are or why `ARH25_S25` is taken from the RF table.
- The input tables are read from absolute paths on the original HPC system
  and are not part of the repository, so the file is a record of the work
  rather than something that renders in place. See [hpc.md](../../docs/hpc.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
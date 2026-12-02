# Internship LUMC investigations
This directory holds three small investigations from the internship at the
Sequencing Analysis Support Core (SASC) of the Leiden University Medical
Center (LUMC). Each investigation has its own subfolder. The subfolders hold
code only: no input data, output tables or results are kept here.

One investigation is an R Markdown file that adds sample information to a
count table. Another is a set of six Slurm scripts that align the R1 reads of
one sample and count them with `htseq-count`. The third is an R Markdown file
that combines two SQANTI2 tables. The files do not state what each
investigation was meant to show, so the tables below only describe what the
code does.

## Folder Overview
Folder                                             | Purpose
-------------------------------------------------- | -------------------------------------------------------------------------------------------------
[generate-count-table/](generate-count-table/)     | Build a count table of selected samples with<br>five BRCA1 and HRDetect annotation rows.
[htseq-count-validation/](htseq-count-validation/) | Align one sample and count it with `htseq-count`<br>on name-sorted and position-sorted BAM files.
[talon-validation/](talon-validation/)             | Combine a SQANTI2 classification table with a<br>SQANTI2 abundance table.

## File Overview
File                                                                                      | Purpose
----------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------
[generate-count-table.rmd](generate-count-table/generate-count-table.rmd)                 | Select samples by `F_ID`, add five BRCA1 and<br>HRDetect annotation rows and write a CSV file.
[run-hisat2.sh](htseq-count-validation/run-hisat2.sh)                                     | Align reads of sample `SARC002` with HISAT2,<br>giving the R1 file as both mates.
[run-samtools.sh](htseq-count-validation/run-samtools.sh)                                 | Convert the SAM file to a BAM file with<br>`samtools view`.
[run-samtools-name-sorted.sh](htseq-count-validation/run-samtools-name-sorted.sh)         | Sort the BAM file by read name with<br>`samtools sort -n`.
[run-samtools-position-sorted.sh](htseq-count-validation/run-samtools-position-sorted.sh) | Sort the BAM file by position with<br>`samtools sort`.
[run-htseq-name-sorted.sh](htseq-count-validation/run-htseq-name-sorted.sh)               | Count reads in the name-sorted BAM file<br>with `htseq-count -r name`.
[run-htseq-position-sorted.sh](htseq-count-validation/run-htseq-position-sorted.sh)       | Count reads in the position-sorted BAM<br>file with `htseq-count -r pos`.
[talon-validation.rmd](talon-validation/talon-validation.rmd)                             | Join the SQANTI2 tables by `isoform`, sort<br>by `count_fl` and write a CSV file.

## Requirements And Usage
Both `.rmd` files are R Markdown documents. Their YAML headers ask for
`md_document` and `html_document` output, each with a table of contents. They
load these R packages:

- `generate-count-table.rmd`: `xml2`, `httr`, `rvest`, `ggplot2`,
  `tidyverse`, `ggpubr` and `dplyr`. A closing Notes block lists `apt-get`
  commands for `libxml2-dev`, `libssl-dev` and `libcurl4-openssl-dev` and
  `install.packages` commands for `xml2`, `httr`, `rvest`, `tidyverse` and
  `ggpubr`.
- `talon-validation.rmd`: `data.table` and `tidyverse`.

The input tables are not part of this repository. `generate-count-table.rmd`
reads four tables from a folder under `/home/jboom/Temp/`:

- `GSE96058_Count_Table_3409.csv`
- `GSE96058_Sample_Mapping.csv`
- `Staaf2019_conversion_PD_ID_External_IDs_WGS_GSE96058_mappingavailable_v2.tsv`
- `Staaf2019_GSE96058-GPL18573-GPL11154_mappingavailable.tsv`

It writes `GSE96058_interesting_samples_with_extra_information.csv`.
`talon-validation.rmd` reads three files and writes `sqanti2_combined.csv`.
The two SQANTI2 tables are in `/home/jboom/Downloads/`; the TALON abundance
file is in `/exports/sasc/jboom/project-pacbio/analysis/`:

- `Alzheimer_IsoSeq2019.postFilter.sqanti_classification.txt`
- `Alzheimer_IsoSeq2019.postFilter.abundance.txt`
- `ValidationPacBio_talon_abundance.tsv`

The six shell scripts in `htseq-count-validation/` use the same Slurm
settings: 25 GB of memory, one CPU per task, a time limit of 120 hours and the
partitions `all,highmem`. They call `hisat2`, `samtools` and `htseq-count` by
name and name no container or Conda environment. `run-hisat2.sh` takes its
HISAT2 index from the project 307 folder under `/exports/sasc/`. The two
`htseq-count` scripts use the Ensembl 94 annotation
`Homo_sapiens.GRCh38.94.correctedContigs.gtf` for `GRCh38_no_alt_analysis_set`
under `/exports/genomes/species/H.sapiens/`. The reads and all outputs are
under `/exports/sasc/jboom/project-htseqtest-307/`. The input and output
paths show the order of the scripts:

1. `run-hisat2.sh` writes `HISAT2_OUTPUT.sam`.
2. `run-samtools.sh` converts it to `HISAT2_OUTPUT.bam`.
3. `run-samtools-name-sorted.sh` and `run-samtools-position-sorted.sh` sort
   that file into `SARC002_NAMESORTED.bam` and `SARC002_POSITIONSORTED.bam`.
4. `run-htseq-name-sorted.sh` and `run-htseq-position-sorted.sh` count the two
   sorted files with `htseq-count -f bam -s reverse`, using `-r name` and
   `-r pos`, and write `SARC002_NAMESORTED.tbl` and
   `SARC002_POSITIONSORTED.tbl`.

The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work
rather than commands that run in place. See [HPC.md](../docs/HPC.md).

## Notes
- `htseq-count-validation/` counts one sample twice, from a name-sorted and
  from a position-sorted BAM file. The folder holds no count tables and
  records no comparison of the two results.
- `run-hisat2.sh` passes the same R1 file to `-1` and `-2`, so no R2 file is
  used. It also runs `hisat2` with `-p 4` under `--cpus-per-task=1`.
- `generate-count-table.rmd` reads `GSE96058_Sample_Mapping.csv`, but the only
  code that uses it, a block that would rename the count table columns, is
  commented out.
- `talon-validation.rmd` reads a TALON abundance file but does not use it. The
  file combines the two SQANTI2 tables only and records no comparison with
  TALON output.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
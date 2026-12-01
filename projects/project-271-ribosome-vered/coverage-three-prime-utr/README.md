# Internship LUMC projects project-271-ribosome-vered coverage-three-prime-utr
This folder holds the scripts and data of steps 14 to 20 of the method text in
[material-and-methods.md](../material-and-methods.md). The scripts add up the
motif counts of ten samples per transcript and motif group, normalise the
counts by the number of motifs and by the total read count of each sample,
calculate a distal to proximal ratio per sample, list the transcripts with
distal and proximal reads in at least three of the five Ctrl samples and write
an annotated ratio table.

The `-redo` folders hold the redone runs of steps 14 to 20, as the method text
states, and the active calls in the three shell scripts use them. The files do
not record why the steps were run again.

The two folders with the motifs in their names each hold a copy of
`3-motif-prep.rmd`, the script of step 14. The three folders that start with
`featurecount-3-motifs-normalized` hold versions of the script of step 20,
`transform-ratio-table.rmd`. Each version reads the tables of step 18 from
the folder it sits in and writes its annotated table there. Step 18 normalises
the counts with the total read counts of step 17, and the folder names contain
`normalized` and `total-read-count`. The files do not say more about the names.

## Script Overview
Script                                                 | Purpose
------------------------------------------------------ | --------------------------------------------------------------------------------------------------
[calculate-ratios.py](calculate-ratios.py)             | Normalise the counts of ten samples and<br>calculate the distal to proximal ratios<br>(step 18)
[calculate-ratios.sh](calculate-ratios.sh)             | Run `calculate-ratios.py` on the table of<br>step 16, `z_featurecount_raw_counts_split.csv`
[check-count-pairs.py](check-count-pairs.py)           | List the transcripts with distal and<br>proximal reads in at least three Ctrl<br>samples (step 19)
[check-count-pairs.sh](check-count-pairs.sh)           | Run `check-count-pairs.py` on the table of<br>step 18 and write the ids to a text file
[combine-groups.py](combine-groups.py)                 | Add up the motif counts per transcript and<br>motif group for ten samples (step 15)
[combine-groups.sh](combine-groups.sh)                 | Run `combine-groups.py` in featurecount<br>mode on the raw counts table of step 14
[combine-motif-counts.rmd](combine-motif-counts.rmd)   | Join the per-sample tables of step 15 and<br>the numbers of motifs into one table<br>(step 16)
[transform-ratio-table.rmd](transform-ratio-table.rmd) | Join the ratio, motif number and read tables<br>with the annotation and fold changes<br>(step 20)

## `featurecount-aataaa-ccytcy-cwggyc` File Overview
File                                                                               | Purpose
---------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------
[3-motif-prep.rmd](featurecount-aataaa-ccytcy-cwggyc/3-motif-prep.rmd)             | Join the ten featureCounts tables by motif<br>and write the raw counts table (step 14)
[motif-counts-split.csv](featurecount-aataaa-ccytcy-cwggyc/motif-counts-split.csv) | Hold the numbers of distal and proximal<br>motifs of 69,175 transcripts

## `featurecount-aataaa-ccytcy-cwggyc-redo` File Overview
File                                                                        | Purpose
--------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------
[3-motif-prep.rmd](featurecount-aataaa-ccytcy-cwggyc-redo/3-motif-prep.rmd) | Join the ten featureCounts tables by motif<br>and write the raw counts table (step 14 redo)

## `featurecount-3-motifs-normalized` File Overview
File                                                                                    | Purpose
--------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------
[motif-counts-split.csv](featurecount-3-motifs-normalized/motif-counts-split.csv)       | Hold the numbers of distal and proximal<br>motifs of 69,175 transcripts
[transform-ratio-table.rmd](featurecount-3-motifs-normalized/transform-ratio-table.rmd) | Join the ratio, motif number and read tables<br>with the annotation, without a filter

## `featurecount-3-motifs-normalized-total-read-count` File Overview
File                                                                                                         | Purpose
------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------
[filtered-transcript-ids.txt](featurecount-3-motifs-normalized-total-read-count/filtered-transcript-ids.txt) | List the 15,298 transcripts that pass the<br>filter of step 19
[motif-counts-split.csv](featurecount-3-motifs-normalized-total-read-count/motif-counts-split.csv)           | Hold the numbers of distal and proximal<br>motifs of 69,175 transcripts
[ratio-tables.zip](featurecount-3-motifs-normalized-total-read-count/ratio-tables.zip)                       | Hold `protein_coding.tsv` (12,104 rows) and<br>`remainder.tsv` (3,194 rows)
[remainder.tsv](featurecount-3-motifs-normalized-total-read-count/remainder.tsv)                             | Hold the 3,194 nonsense_mediated_decay and<br>polymorphic_pseudogene rows of the ratio table
[test.csv](featurecount-3-motifs-normalized-total-read-count/test.csv)                                       | Hold the 20 read count columns of 9<br>transcripts (input of a commented-out call)
[test.txt](featurecount-3-motifs-normalized-total-read-count/test.txt)                                       | List the 5 transcripts of `test.csv` that<br>pass the filter of step 19
[transform-ratio-table.rmd](featurecount-3-motifs-normalized-total-read-count/transform-ratio-table.rmd)     | Filter the ratio table with the ids file, add<br>the annotation and split it by biotype

## `featurecount-3-motifs-normalized-total-read-count-redo` File Overview
File                                                                                                              | Purpose
----------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------
[filtered-transcript-ids.txt](featurecount-3-motifs-normalized-total-read-count-redo/filtered-transcript-ids.txt) | List the 15,378 transcripts that pass the<br>filter of step 19
[motif-counts-split.csv](featurecount-3-motifs-normalized-total-read-count-redo/motif-counts-split.csv)           | Hold the numbers of distal and proximal<br>motifs of 69,175 transcripts
[ratio-tables.zip](featurecount-3-motifs-normalized-total-read-count-redo/ratio-tables.zip)                       | Hold `protein_coding.tsv` (12,189 rows) and<br>`remainder.tsv` (3,189 rows)
[remainder.tsv](featurecount-3-motifs-normalized-total-read-count-redo/remainder.tsv)                             | Hold the 3,189 nonsense_mediated_decay and<br>polymorphic_pseudogene rows of the ratio table
[transform-ratio-table.rmd](featurecount-3-motifs-normalized-total-read-count-redo/transform-ratio-table.rmd)     | Filter the ratio table with the ids file, add<br>the annotation and split it by biotype

## Requirements And Usage
- Python 3 with pandas runs the three Python scripts, and
  `calculate-ratios.py` also imports NumPy. R with the tidyverse and dplyr
  runs the R Markdown files.
- All three Python scripts take the count table with `-i/--input`.
  `combine-groups.py` also takes `-t/--type`, which is `htseq` or
  `featurecount`. `check-count-pairs.py` prints the transcript ids to standard
  output.
- `calculate-ratios.py` writes its three tables to a hard-coded folder, and
  so does `combine-groups.py` in featurecount mode. In htseq mode
  `combine-groups.py` writes to the current folder.
- Not stored: the featureCounts and htseq tables that `3-motif-prep.rmd` and
  `combine-motif-counts.rmd` read, `annotation.txt`, the two fold change
  tables that `transform-ratio-table.rmd` reads from an `analysis/12_diffexpr/`
  folder, and every table the scripts write apart from the files listed above.
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See
  [hpc.md](../../../docs/hpc.md). The shell scripts call the Python scripts
  and folders by names with underscores, and none of the three shell scripts
  has `#SBATCH` lines.

## Notes
- The active calls in the shell scripts use the `-redo` folders.
  `combine-groups.sh` reads the table of step 14 from
  `featurecount-aataaa-ccytcy-cwggyc-redo/`, `calculate-ratios.sh` reads the
  table of step 16 there, and `check-count-pairs.sh` reads and writes in
  `featurecount-3-motifs-normalized-total-read-count-redo/`. Other calls stay
  in the scripts as comments. Those of `combine-groups.sh` include an
  `htseq/` and a `featurecount/` folder that are not stored, and a
  commented-out call in `check-count-pairs.sh` reads `test.csv` and writes
  `test.txt` in `featurecount-3-motifs-normalized-total-read-count/`.
- In featurecount mode `combine-groups.py` writes the per-sample tables and the
  table of the numbers of motifs to `featurecount-aataaa-ccytcy-cwggyc-redo/`.
  `combine-motif-counts.rmd` reads them there and writes
  `z_featurecount_raw_counts_split.csv` there. `calculate-ratios.py` writes its
  three tables to `featurecount-3-motifs-normalized-total-read-count-redo/`.
- `combine-motif-counts.rmd` also loads the htseq and featureCounts tables and
  calculates counts per million with `get_cpm`. These sections are active
  code, but their `write.csv` lines are commented out, so
  `z_featurecount_raw_counts_split.csv` is the only file the script writes.
- The two copies of `3-motif-prep.rmd` differ only in paths. Both write
  `featurecount_AATAAA_CCYTCY_CWGGYC_raw_counts.csv`.
- `transform-ratio-table.rmd` in this folder and in
  `featurecount-3-motifs-normalized/` have no filter on the transcript ids and
  no split by biotype. The version in this folder reads and writes in
  `featurecount-3-motifs-normalized-total-read-count-redo/` and writes the
  annotated table under the name that step 20 gives. The three versions in the
  folders that start with `featurecount-3-motifs-normalized` write the
  annotated table under one other name.
- The versions in the two `featurecount-3-motifs-normalized-total-read-count*`
  folders blank the zero normalised read counts, reorder the `Reads_*` columns,
  filter the ratio table with `filtered-transcript-ids.txt` and split the
  annotated table by `Transcript_Biotypes` into `protein_coding.tsv` and
  `remainder.tsv`. A comment in them reads "Filtered out: tr_c_gene and
  ig_c_gene". The two versions differ only in folder paths.
- Each `remainder.tsv` is identical to the `remainder.tsv` entry of the
  `ratio-tables.zip` in the same folder. The zip entries carry the date
  2021-06-08 in `featurecount-3-motifs-normalized-total-read-count/` and
  2021-06-22 in its `-redo` folder.
- `motif-counts-split.csv` exists in four folders with identical content. A
  script reads the copy in each of the three folders that start with
  `featurecount-3-motifs-normalized`, and no script reads the copy in
  `featurecount-aataaa-ccytcy-cwggyc/`. Large duplicate files are listed under
  Duplicated Files in [TODO.md](../../../TODO.md).
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
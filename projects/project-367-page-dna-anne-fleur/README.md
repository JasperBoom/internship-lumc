# Internship LUMC projects project-367-page-dna-anne-fleur
This folder holds the peptide analysis of project 367. A Python script
extracts the 21 nucleotides between two flanking sequences from the reads of
a FASTQ file and translates them into a peptide of seven amino acids. Shell
scripts run it on the samples and on a small test set. Three R Markdown
files normalise, filter, combine and plot the peptide counts.

The data are 23 samples, numbered 24 to 46 in the names of the shell
scripts. The notes list 21 tissue samples, one amplified library sample and
one naive library sample. The plot files split samples 24 to 44 into three
groups of seven, called Wild-Type, MDX and D2-MDX, and label the samples of
each group Diaphragm, Gastrocnemius, Triceps, Heart, Liver, Kidney and
Brain. The notes describe the samples, the sequences around the peptide
area, the test set, the filtering steps and the plots to make; see
[SAMPLE-AND-SEQUENCE-NOTES.md](SAMPLE-AND-SEQUENCE-NOTES.md).

## Folder Overview
Folder                              | Purpose
----------------------------------- | ---------------------------------------------------------------------------------------
[scripts/](scripts/README.md)       | Run the peptide script and count the peptides of<br>each sample. One script per sample.
[references/](references/README.md) | Hold a third-party overview document and two<br>third-party Perl scripts.

## File Overview
File                                                                     | Purpose
------------------------------------------------------------------------ | ---------------------------------------------------------------------------
[combine-count-tables.rmd](combine-count-tables.rmd)                     | Normalise, filter and combine the<br>per-sample peptide counts.
[create-frequency-plot.rmd](create-frequency-plot.rmd)                   | Plot the frequency of peptide counts<br>for three sample groups.
[create-heatmaps.rmd](create-heatmaps.rmd)                               | Plot heatmaps of peptide counts for<br>three sample groups.
[process-peptides.py](process-peptides.py)                               | Extract and translate the 21-nucleotide<br>peptide area of FASTQ reads.
[run-process-peptides.sh](run-process-peptides.sh)                       | Run the peptide script on the test set<br>and count the peptides.
[SAMPLE-AND-SEQUENCE-NOTES.md](SAMPLE-AND-SEQUENCE-NOTES.md)             | Describe the samples, flanking sequences,<br>test set, filtering and plots.
[small-test-set.fastq](small-test-set.fastq)                             | Hold the eleven reads of the test set.
[small-test-set.peptides.txt](small-test-set.peptides.txt)               | List the five peptides that pass the<br>checks.
[small-test-set.peptides.counts.tsv](small-test-set.peptides.counts.tsv) | Count the unique peptides of the test<br>set.
[text/filtered-peptides.txt](text/filtered-peptides.txt)                 | Record the peptides removed per sample by<br>the sample 45 filter.
[text/library-size.txt](text/library-size.txt)                           | Record the total read count per sample.
[text/unique-peptides.txt](text/unique-peptides.txt)                     | Record the number of unique peptides per<br>sample.

## Requirements And Usage
`process-peptides.py` needs Python and uses only its standard library. The
R Markdown files render to Markdown and HTML with a table of contents. They
load `tidyverse` and `dplyr`. The plot files also load `ggplot2`,
`data.table`, `plyr` and `stringr`, and the heatmap file also loads
`gplots`, `RColorBrewer` and `pheatmap`. The shell scripts use `python`,
`sort`, `uniq` and `awk`.

The files work together in this order:

1. The shell scripts in [scripts/](scripts/README.md) run
   `process-peptides.py` on the FASTQ file of each sample. They write a
   list of peptides and a table of peptide counts per sample.
2. `combine-count-tables.rmd` loads the 23 count tables and normalises the
   counts to counts per million: the count divided by the read total of the
   sample, multiplied by one million. It subtracts the count of sample 46
   from that of sample 45 for each peptide and writes the table, sorted on
   sample 45 and on sample 46, to
   `Amplified_Naive_Abundancy_Check_Sorted_On_Sample_45.tsv` and
   `Amplified_Naive_Abundancy_Check_Sorted_On_Sample_46.tsv`. It removes the
   peptides with a normalised count above 2.34 in sample 45 from the other
   samples, keeps the top 10000 peptides per sample and writes the combined
   table `All_Samples.tsv`. That table holds samples 24 to 44 and 46, but not
   sample 45.
3. `create-frequency-plot.rmd` and `create-heatmaps.rmd` load
   `All_Samples.tsv`, drop sample 46 and work on samples 24 to 44 per group.
   The first bins the normalised counts of each sample, plots the number of
   unique peptides against the frequency on log2 axes and writes the plots
   to `plot_1.pdf`. The second takes the top 200 peptides per sample and
   draws heatmaps of the counts per million and of log10(CPM+1). It then sums
   the counts per peptide for each group without its Liver and Kidney
   samples, takes the top 200 of those sums and draws a third set of
   log10(CPM+1) heatmaps for those peptides.

`process-peptides.py` takes the options `--input` (the FASTQ file),
`--start` (the sequence left of the peptide), `--end` (the sequence right of
the peptide) and `--version`. This call uses the start and end sequences of
the test set:

```bash
python process-peptides.py --input small-test-set.fastq \
    --start "CCTTTAGTGGTACCTTTCTATTCTCACTCT" --end "GGTGGAGGT"
```

The script prints one peptide per line. A read gives a peptide when exactly
21 nucleotides lie between the start and the end sequence, every third
nucleotide of them is a G or T and none is an N. TAG is translated into Q
and the stop codons TAA and TGA into X. `run-process-peptides.sh` runs the
script on the test set. It writes the peptides to a `.peptides.txt` file and
a tab-separated count table with the header `Peptide` and `Count` to a
`.peptides.counts.tsv` file.

The shell scripts and the R Markdown files use absolute paths under
`/exports/sasc/`. `run-process-peptides.sh` calls the Python script and the
test set, and names its output files, under different names and paths than the
files in this folder. The scripts keep the absolute HPC paths, Conda
environments and Slurm settings they had when they were run, so they are a
record of the work rather than commands that run in place. See
[HPC.md](../../docs/HPC.md).

## Notes
- A comment in `combine-count-tables.rmd` calls samples 45 and 46 two
  control samples that are used to correct the other samples, and labels 45
  naive and 46 amplified. The primer table in the overview document in
  [references/](references/README.md) gives the opposite order: sample 45
  matches the amplified library and sample 46 the naive library. Another
  comment says that the project owners decided on a maximum normalised count
  of 2.34, written there as 2,34.
- The same file writes two tables of the counts before normalisation,
  `Before_Normalization_All_Samples.tsv` and
  `Before_Normalization_Filtered_All_Samples.tsv`. A comment says that
  Anne-Fleur requested the combined table to be supplied in a
  non-normalised format as well.
- A comment in both plot files says that the sample groups represent
  different mouse models.
- The files in `text/` hold numbers per sample: the total read count, the
  number of unique peptides and the peptides removed by the sample 45
  filter. Nothing in this folder writes them. The read totals are the same
  numbers as the divisors in `combine-count-tables.rmd`.
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../LICENSE.md).
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
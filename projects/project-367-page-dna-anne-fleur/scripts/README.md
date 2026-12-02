# Internship LUMC projects project-367-page-dna-anne-fleur scripts
This folder holds 23 shell scripts, one for each of the samples 024 to 046.
Each script runs [process-peptides.py](../process-peptides.py) on the FASTQ
file of one sample and counts the peptides it prints. The commands are the
same ones that [run-process-peptides.sh](../run-process-peptides.sh) runs
for the test set, so the scripts are per-sample runs of the Python script.

Apart from the sample number and the eight-letter barcode in the input file
name, the 23 scripts are identical. Each one has a comment such as
`# Sample 024:` above its first command.

## Script Overview
Script                                                              | Purpose
------------------------------------------------------------------- | -----------------------------------------------------------------------------------------------------------
[sample-024.sh](sample-024.sh)<br>to [sample-046.sh](sample-046.sh) | Run the peptide script on the FASTQ file of one<br>sample and count the peptides. One script per<br>sample.

## Requirements And Usage
The scripts take no arguments. They need `python`, `sort`, `uniq` and `awk`.
They call `python` directly: they contain no Slurm directives and do not
activate a Conda environment. Each script runs three steps for its sample:

1. Run `process-peptides.py` with the FASTQ file of the sample as `--input`,
   the start sequence `CCTTTAGTGGTACCTTTCTATTCTCACTCT` as `--start` and
   the end sequence `GGTGGAGGT` as `--end`. The peptides, one per line, go
   to a `.peptides.txt` file.
2. Write the header `Peptide` and `Count`, separated by a tab, to a
   `.peptides.counts.tsv` file.
3. Sort the peptides, count the unique ones with `uniq -c` and append them
   to the `.peptides.counts.tsv` file as the peptide and its count,
   separated by a tab.

The input is a FASTQ file named
`HVFVFDSXY_104281-001-<sample>_<barcode>_L003_R1.fastq`, where `<sample>` is
the three-digit sample number and `<barcode>` the eight-letter barcode, for
example `AGTAAGTA` for sample 024. The two output files have the same base
name as the input:

- `.peptides.txt`: one peptide of seven amino acids per line.
- `.peptides.counts.tsv`: tab-separated, with the header `Peptide` and
  `Count` and one row per unique peptide, sorted by peptide.

The scripts read the FASTQ files from a `data/NGS_data/` folder and write
the outputs to an `analysis/02_ngs_data/counts/` folder, both under the same
project folder in `/exports/sasc/`. The scripts keep the absolute HPC paths,
Conda environments and Slurm settings they had when they were run, so they
are a record of the work rather than commands that run in place. See
[HPC.md](../../../docs/HPC.md).

## Notes
- The scripts call the Python script by an absolute HPC path and under a
  different name than [process-peptides.py](../process-peptides.py) in the
  parent folder.
- The FASTQ files of the samples are not part of this repository. Only the
  test set in the parent folder is.
- [combine-count-tables.rmd](../combine-count-tables.rmd) loads the 23
  `.peptides.counts.tsv` files from the paths that these scripts write.
- In the R Markdown files of the parent folder, samples 24 to 44 are three
  groups of seven and samples 45 and 46 are control samples. See
  [README.md](../README.md) and
  [SAMPLE-AND-SEQUENCE-NOTES.md](../SAMPLE-AND-SEQUENCE-NOTES.md).
- Known problems in the Python script that these scripts call are listed
  under Script Review in [TODO.md](../../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
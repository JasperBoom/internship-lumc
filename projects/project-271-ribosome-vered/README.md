# Internship LUMC projects project-271-ribosome-vered
This folder holds the scripts and data of project 271. The method text in
[MATERIAL-AND-METHODS.md](MATERIAL-AND-METHODS.md) lists 20 steps that search
the three prime UTR of every Ensembl v103 transcript for three motifs, count
the reads that overlap the motif locations and compare the distal and
proximal counts. This README does not repeat the steps. The tables below list
the folders and the files that no sub-README covers.

The scripts name the three motifs and their groups: AATAAA (distal), CCYTCY
(proximal) and CWGGYC (proximal). They name the samples Ctrl_1 to Ctrl_5 and
Sh81_1 to Sh81_5. Step 19 of the method text speaks of five control samples,
and a comment in `combine-motif-counts.rmd` reads "Combine control and
sh81". The files do not say what Sh81 stands for.

## Folder Overview
Folder                                                          | Purpose
--------------------------------------------------------------- | ----------------------------------------------------------------------------------------------
[coverage-three-prime-utr/](coverage-three-prime-utr/README.md) | Normalise the motif read counts and<br>calculate distal to proximal ratios<br>(steps 14 to 20)
[extract-three-prime-utr/](extract-three-prime-utr/)            | Extract the three prime UTR lines and the<br>transcript ids from the Ensembl 94 GTF file
[generate-three-prime-utr-gtf/](generate-three-prime-utr-gtf/)  | Create a GTF file with the three prime UTR<br>of every transcript
[manual-motif-finding/](manual-motif-finding/README.md)         | Hold the transcriptomic (steps 2 to 10)<br>and genomic approaches to find motifs
[motifscan/](motifscan/)                                        | Install MotifScan and scan the Ensembl 94<br>three prime UTR regions for motifs
[run-star-indexing/](run-star-indexing/)                        | Generate a STAR index from the single-line<br>transcript FASTA file (step 11)

## Script Overview
Script                                                                                          | Purpose
----------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------
[three-prime-utr.sh](extract-three-prime-utr/three-prime-utr.sh)                                | Extract the three prime UTR lines of the<br>Ensembl 94 GTF file and isolate the<br>transcript ids
[generate-three-prime-utr-gtf.py](generate-three-prime-utr-gtf/generate-three-prime-utr-gtf.py) | Create the three prime UTR GTF file from a<br>FASTA file and a length table
[generate-three-prime-utr-gtf.sh](generate-three-prime-utr-gtf/generate-three-prime-utr-gtf.sh) | Run the Python script on the transcript<br>FASTA file and the length table
[setup-motifscan.sh](motifscan/setup-motifscan.sh)                                              | Set up MotifScan with hg38 and `jaspar_core`,<br>scan a UTR BED file and convert a GTF to BED
[star-indexing.sh](run-star-indexing/star-indexing.sh)                                          | Generate a STAR index from the single-line<br>transcript FASTA and sorted GTF files<br>(step 11)

## File Overview
File                                                                                                                                    | Purpose
--------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------
[MATERIAL-AND-METHODS.md](MATERIAL-AND-METHODS.md)                                                                                      | List the 20 steps of the<br>motif check with their<br>output files and scripts
[ensembl.103.three.prime.utr.single.line.lengths.tbl](generate-three-prime-utr-gtf/ensembl.103.three.prime.utr.single.line.lengths.tbl) | List the three prime UTR<br>lengths of 81,764<br>transcripts
[homo-sapiens.grch38.103.sorted.gtf.idx](run-star-indexing/homo-sapiens.grch38.103.sorted.gtf.idx)                                      | Hold an index of the<br>sorted Ensembl 103 GTF<br>file

## Requirements And Usage
- Python 3 with pandas runs the Python scripts, and `calculate-ratios.py`
  also imports NumPy. The R Markdown files load the tidyverse.
- The shell scripts call gffread, STAR and MotifScan. The method text also
  names featureCounts and `samtools flagstat`.
- Not stored here: the Ensembl annotation and genome files, the STAR
  alignments, the featureCounts tables and the scripts of steps 12 and 13.
- `generate-three-prime-utr-gtf.py` takes the single-line transcript FASTA
  file with `-i/--input` and the length table with `-l/--length`. It prints
  the GTF lines to standard output.
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See [HPC.md](../../docs/HPC.md).
  The shell scripts call the Python scripts and folders by names with
  underscores, and none of the nine shell scripts has `#SBATCH` lines.

## Notes
- The method text links scripts in `coverage-three-prime-utr/`,
  `manual-motif-finding/transcriptomic-approach/` and `run-star-indexing/`.
  It links nothing in `extract-three-prime-utr/`,
  `generate-three-prime-utr-gtf/`, `motifscan/` or the other folders of
  `manual-motif-finding/`. The files do not record how those scripts relate
  to the 20 steps.
- `generate-three-prime-utr-gtf.sh` writes a file named
  `ensembl.103.three.prime.utr.gtf`. Step 4 of the method text lists the
  same name for the output of a `grep` in `generate-files.sh`.
- Large duplicate files are listed under Duplicated Files in
  [TODO.md](../../TODO.md). In this folder these are the `.tbl` file in
  `generate-three-prime-utr-gtf/` and the `.gtf.idx` file in
  `run-star-indexing/`, which also exist in `manual-motif-finding/`.
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../../TODO.md), and open points about the method text under
  Documentation Review.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
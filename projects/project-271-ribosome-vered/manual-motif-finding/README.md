# Internship LUMC projects project-271-ribosome-vered manual-motif-finding
This folder holds two approaches to find motifs in the three prime UTR. The
transcriptomic approach starts from the Ensembl 103 annotation. The method
text in [material-and-methods.md](../material-and-methods.md) links its
scripts in steps 2 to 5 and 7 to 10. The genomic approach starts from the
Ensembl 94 annotation, and the method text does not link it.

The `reference/` folder holds index and dictionary files named after the
sorted Ensembl 103 GTF file and the primary assembly FASTA file, which
`generate-files.sh` reads from a `reference/` folder. `check-utr-lengths.rmd`
compares tables of three prime UTR lengths.

## Folder Overview
Folder                                               | Purpose
---------------------------------------------------- | ----------------------------------------------------------------------------------------------------
[genomic-approach/](genomic-approach/)               | Build the three prime UTR sequences<br>from the Ensembl 94 GTF file and run the<br>motif check
[reference/](reference/)                             | Hold index and dictionary files of the<br>sorted Ensembl 103 GTF and primary<br>assembly FASTA files
[transcriptomic-approach/](transcriptomic-approach/) | Turn the Ensembl 103 GTF file into UTR<br>lengths and motif positions (steps 2 to 10)

## Script Overview
Script                                         | Purpose
---------------------------------------------- | --------------------------------------------------------------------------------------
[check-utr-lengths.rmd](check-utr-lengths.rmd) | Compare the three prime UTR lengths in the<br>`.tbl` file with two other length tables

## Genomic Approach Script Overview
Script                                              | Purpose
--------------------------------------------------- | ---------------------------------------------------------------------------------------------
[check-motifs.py](genomic-approach/check-motifs.py) | Convert five motifs into regular expressions<br>and print them with the FASTA headers
[generate-gtf.py](genomic-approach/generate-gtf.py) | Rewrite the lines of a GTF file in one of two<br>steps (`-o` or `-t`) and print the result
[generate-gtf.sh](genomic-approach/generate-gtf.sh) | Run the steps from the three prime UTR lines of<br>the Ensembl 94 GTF file to the motif check

## Genomic Approach File Overview
File                                      | Purpose
----------------------------------------- | ------------------------------------------------------------------------------------------
[counts.txt](genomic-approach/counts.txt) | List 67,168 ids with the number of times each<br>occurs in `test.txt`, in `uniq -c` format
[test.fasta](genomic-approach/test.fasta) | Hold nine records with headers of the form<br>`id$chromosome$start$end$score$strand$frame`
[test.txt](genomic-approach/test.txt)     | List 115,754 transcript ids, one per line;<br>67,168 are distinct
[test1.txt](genomic-approach/test1.txt)   | List the same ids and counts as `counts.txt`<br>in another order

## Transcriptomic Approach Script Overview
Script                                                         | Purpose
-------------------------------------------------------------- | ------------------------------------------------------------------------------------------------
[check-motifs.py](transcriptomic-approach/check-motifs.py)     | Search the three prime UTRs of transcripts for<br>AATAAA, CCYTCY and CWGGYC and print GTF lines
[generate-files.sh](transcriptomic-approach/generate-files.sh) | Run the commands of steps 2 to 5 and 7 to 10<br>of the method text in order
[generate-gtf.py](transcriptomic-approach/generate-gtf.py)     | Rewrite transcript names in a GTF file (`-o`)<br>or list sequence lengths in a FASTA file (`-t`)

## Transcriptomic Approach File Overview
File                                                                                                                               | Purpose
---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------
[ensembl.103.three.prime.utr.single.line.lengths.tbl](transcriptomic-approach/ensembl.103.three.prime.utr.single.line.lengths.tbl) | List the three prime UTR<br>lengths of 81,764<br>transcripts (step 9)

## Reference File Overview
File                                                                                                         | Purpose
------------------------------------------------------------------------------------------------------------ | -----------------------------------------------------------------------
[homo-sapiens.grch38.103.sorted.gtf.idx](reference/homo-sapiens.grch38.103.sorted.gtf.idx)                   | Hold an index of the sorted<br>Ensembl 103 GTF file
[homo-sapiens.grch38.dna.primary-assembly.dict](reference/homo-sapiens.grch38.dna.primary-assembly.dict)     | Hold a dictionary of 194<br>sequences with name, length<br>and checksum
[homo-sapiens.grch38.dna.primary-assembly.fa.fai](reference/homo-sapiens.grch38.dna.primary-assembly.fa.fai) | Hold a FASTA index of 194<br>sequences
[homo-sapiens.grch38.dna.primary-assembly.fai](reference/homo-sapiens.grch38.dna.primary-assembly.fai)       | Hold the same index as the<br>`.fa.fai` file

## Requirements And Usage
- Python 3 runs the four Python scripts. All four import argparse and re, and
  the transcriptomic `check-motifs.py` also imports pandas. R with data.table
  and the tidyverse runs `check-utr-lengths.rmd`.
- Both `check-motifs.py` scripts take the FASTA file with `-i/--input`, and
  the transcriptomic one also takes the length table with `-l/--length`. Both
  `generate-gtf.py` scripts take a file with `-i/--input` and select a step
  with `-o/--one True` or `-t/--two True`. All four scripts print to standard
  output.
- Both shell scripts call gffread. `generate-files.sh` has the plain-text
  line `Use nano` under the comment "Remove first couple of lines from gtf",
  and both shell scripts have the plain-text line `Use igv tools.` under a
  comment about sorting the GTF file. These lines name the tool for a manual
  step and are not shell commands.
- Not stored: the GTF and FASTA files that the shell scripts read, the
  gffread program, the two other length tables that `check-utr-lengths.rmd`
  reads, and every file the scripts write apart from the files listed above.
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See
  [hpc.md](../../../docs/hpc.md). The two shell scripts call the Python
  scripts and folders by names with underscores, and neither has `#SBATCH`
  lines.

## Notes
- `check-utr-lengths.rmd` joins the `.tbl` file with two length tables by
  `transcript_id`, one at a time. It gives the length columns of the two
  tables the prefixes `old_94_` and `new_103_` and adds a `compare` column
  that is `TRUE` where the two lengths are equal and `FALSE` where they
  differ. Only the first comparison is written, to
  `length_comparison_table.csv`.
- The genomic `generate-gtf.py` step `-o` adds the chromosome, start, end,
  score, strand and frame to the transcript id, separated by dollar signs,
  and replaces spaces with ampersands. Its step `-t` turns the ampersands
  back into spaces. The transcriptomic `generate-gtf.py` step `-o` replaces
  the transcript name with the transcript id, score, strand and frame,
  separated by dollar signs. Its step `-t` joins the sequences that share a
  header in a single-line FASTA file and prints each header with the length
  of its sequence.
- The genomic `check-motifs.py` converts AATAAA, ATTAAA, CCYTCY, CWGGYC and
  GARGAM into regular expressions and prints them with the FASTA headers. The
  code that searches the sequences is left commented out. The transcriptomic
  `check-motifs.py` searches the last nucleotides of every transcript in the
  length table, as many as the table gives, for AATAAA, CCYTCY and CWGGYC and
  prints every hit as a GTF line.
- No script in `genomic-approach/` reads or writes `counts.txt`, `test.txt`
  or `test1.txt`, and their origin is not recorded. The last command of
  `generate-gtf.sh` reads a file named `test.fasta`. A commented-out call in
  `generate-files.sh` names a `test.fa` that is not stored.
- The docstring of the transcriptomic `check-motifs.py` mentions a transcript
  FASTA file from Ensembl annotation 94, while `generate-files.sh` builds its
  input from annotation 103.
- `ensembl.103.three.prime.utr.single.line.lengths.tbl` also exists in
  `../generate-three-prime-utr-gtf/`, and
  `homo-sapiens.grch38.103.sorted.gtf.idx` also exists in
  `../run-star-indexing/`. The two `.fai` files in `reference/` are identical.
  Large duplicate files are listed under Duplicated Files in
  [TODO.md](../../../TODO.md).
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
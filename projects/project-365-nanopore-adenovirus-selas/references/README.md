# Internship LUMC projects project-365-nanopore-adenovirus-selas references
This folder contains one file, `prep-de.py`, a third-party Python script that
writes count matrices for genes and transcripts from the output of
`stringtie -e`. It is kept verbatim.

In this project, [run-prep-de.sh](../stringtie/run-prep-de.sh) in
[stringtie/](../stringtie/README.md) is the script that runs the count matrix
step. It calls a helper in the HPC folder `src/08_stringtie/scripts/`, not
this file.

## File Overview
File                     | Purpose
------------------------ | ------------------------------------------------------------------------------
[prep-de.py](prep-de.py) | Write gene and transcript count matrices<br>from the output of `stringtie -e`.

## Requirements And Usage
The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work rather
than commands that run in place. See [hpc.md](../../../docs/hpc.md).

`prep-de.py` has a `python3` shebang, imports only modules of the Python
standard library and reads its options with `optparse`. Its description reads
"Generates two CSV files containing the count matrices for genes and
transcripts, using the coverage values found in the output of `stringtie -e`".
The options are:

- `-i`, `--input` or `--in`: a folder with one sub-directory per sample, or a
  text file with a sample ID and the path to its GTF file on each line. The
  default is `.`.
- `-g` and `-t`: the output files for the gene and the transcript count
  matrix. The defaults are `gene_count_matrix.csv` and
  `transcript_count_matrix.csv`.
- `-l` or `--length`: the average read length. The default is 75.
- `-p` or `--pattern`: a regular expression that selects the sample
  sub-directories.
- `-c` or `--cluster`: cluster genes that overlap with different gene IDs.
  `-k` sets the prefix of the new gene IDs (default `prepG`) and `--legend`
  the legend file (default `legend.csv`).
- `-s` or `--string`: the prefix of the gene IDs that StringTie assigned
  (default `MSTRG`).
- `-v`: enable verbose processing.

The count of a transcript is `ceil(coverage * length / read length)`, where
the coverage is the `cov` value in the GTF line and the length is the sum of
the exon lengths. The count of a gene is the sum of the counts of its
transcripts. When the first line of a sample GTF file is a comment without
`-e` or without a `-G` file, the script stops with an error. It warns when a
sample was made with a different `-G` file than the first sample.

`run-prep-de.sh` calls its helper twice with `--length=1300`: once with a
sample list of the aligned results and once with one of the corrected results,
both in `src/08_stringtie/scripts/`. Each call writes a gene and a transcript
count matrix to `src/08_stringtie/abundance/`, with `_aligned` or `_corrected`
in the file names.

## Notes
- The file carries no author, source, version or licence text, so its origin
  is not recorded here.
- The options that `run-prep-de.sh` passes (`--input`, `-g`, `-t` and
  `--length`) are options of `prep-de.py`. Whether the helper in the HPC
  folder is identical to this file is not recorded.
- The sample list files that `run-prep-de.sh` reads are not part of this
  repository.
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
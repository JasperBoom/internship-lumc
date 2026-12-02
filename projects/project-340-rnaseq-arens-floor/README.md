# Internship LUMC projects project-340-rnaseq-arens-floor
This folder holds `umi-tools-header-prep/`, a Python script that rewrites the
headers of a gzip-compressed FASTQ file, and a Slurm script that runs the
Python script on every `*.fastq.gz` file in one data directory.

The folder name mentions UMI-tools. The files do not, and they do not say what
the rewritten headers are used for.

## Script Overview
Script                                                 | Purpose
------------------------------------------------------ | ---------------------------------------------------------------------------------------
[fix-headers.py](umi-tools-header-prep/fix-headers.py) | Rewrite the headers of a gzip-compressed<br>FASTQ file and write an uncompressed file.
[fix-headers.sh](umi-tools-header-prep/fix-headers.sh) | Run the header script as a Slurm job on every<br>`*.fastq.gz` file in a data directory.

## Requirements And Usage
`fix-headers.py` needs Python 3 and uses only the standard library (`argparse`
and `gzip`). It reads a gzip-compressed FASTQ file with `-i`/`--input` and
writes an uncompressed file with `-o`/`--output`. In every line that starts
with `@`, it replaces the last colon of the first space-separated part with an
underscore and keeps only the first two parts. All other lines are copied
unchanged. The script is called as follows:
```bash
python3 fix-headers.py --input sample.fastq.gz --output sample_fixed.fastq
```

`fix-headers.sh` is a Slurm script with `--mem=10G`, one CPU, a time limit of
120 hours and the partitions `all,highmem`. It loops over the `*.fastq.gz`
files in one absolute data directory and writes `<name>_fixed.fastq` next to
each input, where `<name>` is the input file name without `.fastq.gz`.

## Notes
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See [HPC.md](../../docs/HPC.md).
- `fix-headers.sh` calls the Python script under a different name and path than
  the file `fix-headers.py` in this folder.
- The notes in `fix-headers.py` keep a Biopython `SeqIO` snippet that makes the
  same header change. The script does not use Biopython.
- Known problems in `fix-headers.py` are listed under Script Review in
  [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
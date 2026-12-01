# Internship LUMC wrappers
This directory holds shell and Python helpers for running tools, from the
internship at the Sequencing Analysis Support Core (SASC) of the Leiden
University Medical Center (LUMC). Each subfolder covers one task or tool.
Most helpers are a single command with the options, container image and paths
of the original run.

The scripts in `reference-indexing/` download reference files and prepare a
sequence dictionary, a FASTA index, a `.refflat` file, HISAT2 splice-site and
exon files and a STAR index. `slurm-commands/slurm-commands.sh` is a cheat
sheet of Slurm, Cromwell, Singularity and Conda commands, not a runnable
script.

## File Overview
File                                                                               | Purpose
---------------------------------------------------------------------------------- | -----------------------------------------------------------------------------------------------------------------------------------
[biowdl-samplesheet/generate.py](biowdl-samplesheet/generate.py)                   | Generate a BioWDL samplesheet from<br>an md5sum listing of FASTQ files.
[biowdl-samplesheet/md5sum-paired.txt](biowdl-samplesheet/md5sum-paired.txt)       | List md5sums of 13 R1 and R2 FASTQ<br>file pairs in the format that<br>`generate.py` reads.
[biowdl-samplesheet/md5sum-single.txt](biowdl-samplesheet/md5sum-single.txt)       | List md5sums of the 13 R1 files of<br>the paired listing.
[black/run-black.sh](black/run-black.sh)                                           | Run Black with line length 79 and<br>target `py38`; a comment marks<br>where the input script goes.
[gatk/run-gatk.sh](gatk/run-gatk.sh)                                               | Run GATK `CombineGenotypingArrayVcfs`<br>4.1.9.0 on two VCF files in<br>Singularity.
[reference-indexing/download.sh](reference-indexing/download.sh)                   | Download Ensembl 101 human GRCh38<br>FASTA and GTF, `gtfToGenePred` and<br>UCSC hg38 SNPs; run the HISAT2<br>SNP extraction script.
[reference-indexing/genome-dictionary.sh](reference-indexing/genome-dictionary.sh) | Create a sequence dictionary of the<br>mouse FASTA file with Picard 2.25.6.
[reference-indexing/genome-indexing.sh](reference-indexing/genome-indexing.sh)     | Index the mouse FASTA file with<br>`samtools faidx` 1.12.
[reference-indexing/gtf-indexing.sh](reference-indexing/gtf-indexing.sh)           | Convert the mouse GTF file to a<br>`.refflat` file with `gtfToGenePred`<br>and `awk`.
[reference-indexing/hisat2-indexing.sh](reference-indexing/hisat2-indexing.sh)     | Extract splice sites and exons from<br>the mouse GTF file with HISAT2 2.2.1.
[reference-indexing/star-indexing.sh](reference-indexing/star-indexing.sh)         | Generate a STAR 2.7.9a genome index<br>from the mouse FASTA and GTF files.
[slurm-commands/slurm-commands.sh](slurm-commands/slurm-commands.sh)               | List Slurm, Cromwell, Singularity and<br>Conda commands as a cheat sheet.

## Requirements And Usage
`generate.py` needs Python with pandas. It reads an md5sum listing of FASTQ
files, such as `md5sum-paired.txt` and `md5sum-single.txt`, and writes
`samplesheet.csv` to the current directory, replacing any existing file. The
columns are sample (left empty), library, readgroup, R1, R1_md5, R2 and
R2_md5. In paired mode, the default, every two consecutive lines become one
row with an R1 and an R2 file. In single mode every line becomes a row with
an R1 file. The data directory given with `-p` is placed in front of every
file name, so it needs a trailing `/`. The options `-l` and `-r` fill the
library and readgroup columns with `lib1` and `rg1`:
```bash
python3 generate.py -i md5sum-paired.txt -p /path/to/data/ -t paired -l -r
```

Six scripts run their tool with `singularity exec` from the Singularity 3.7.0
installation under `/share/software/`. They use the options `--containall`
and `--bind /exports` and one of these images from
`docker://quay.io/biocontainers/`:

- `gatk4:4.1.9.0--py39_0` in `run-gatk.sh`
- `hisat2:2.2.1--h1b792b2_3` in `download.sh` and `hisat2-indexing.sh`
- `picard:2.25.6--hdfd78af_0` in `genome-dictionary.sh`
- `samtools:1.12--h9aed4be_1` in `genome-indexing.sh`
- `star:2.7.9a--h9ee0642_0` in `star-indexing.sh`

The `reference-indexing/` scripts use relative file names, so they expect
their inputs in the working directory. The FASTA file
`Mus_musculus.GRCm38.dna.primary_assembly.fa` is used for the dictionary, the
FASTA index and the STAR index. The GTF file `Mus_musculus.GRCm38.102.gtf` is
used for the `.refflat` file, the HISAT2 files and the STAR index.
`star-indexing.sh` writes the STAR index to `star_index`.

`download.sh` fetches files with `wget` and rewrites the SNP table with `awk`,
which removes the `chr` prefix from column 2 and renames `M` to `MT`.
`gtf-indexing.sh` downloads the UCSC `gtfToGenePred` tool with `wget`, runs
`chmod 777` on it, converts the GTF file with `gtfToGenePred -genePredExt`
and selects columns with `awk`.

Six of the nine shell scripts start with a Slurm header. `run-gatk.sh` asks
for 30 GB and one CPU, `genome-dictionary.sh` and `genome-indexing.sh` for
10 GB and one CPU, `hisat2-indexing.sh` and `star-indexing.sh` for 40 GB and
six CPUs, and `slurm-commands.sh` for 1 GB and one CPU. All six set a time
limit of 120 hours and the partitions `all,highmem`. `run-black.sh`,
`download.sh` and `gtf-indexing.sh` have no Slurm header. The scripts keep
the absolute HPC paths, Conda environments and Slurm settings they had when
they were run, so they are a record of the work rather than commands that run
in place. See [hpc.md](../docs/hpc.md).

## Notes
- `slurm-commands.sh` is a cheat sheet and not a runnable script. It holds
  placeholders such as `<jobid>`, so `bash -n` reports a syntax error.
- `download.sh` downloads human GRCh38 files (Ensembl release 101 and the UCSC
  hg38 table `snp151Common`), but its last command and the other
  `reference-indexing/` scripts name mouse GRCm38 files. No script in this
  folder downloads the mouse files.
- In `download.sh`, `wget` fetches `snp151Common.txt.gz`, while the `awk`
  command reads `snp151Common.txt`. No command unpacks the archive.
- `hisat2-indexing.sh` extracts splice sites and exons only. No script in
  this folder runs `hisat2-build`.
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
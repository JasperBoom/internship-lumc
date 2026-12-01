# Internship LUMC projects project-canu-region-assembly-karoly
This folder holds five Slurm scripts for a region assembly. They index two
PacBio BAM files, extract the unaligned reads and the reads of the region
`chr3:195,568,702-197,736,719` from one of them, convert the extracts to
FASTQ and FASTA and run Canu with a genome size of 2,000,000.

The folder name carries the name Karoly. The files do not say what CHM1 and
HG002 are, which locus the region covers or what the assembly gave.
`run-canu.sh` reads `*.fasta` from the `data` folder of `project-karoly-canu`,
while `fastq-to-fasta.sh` writes its FASTA file to the `data` folder of
`project-karoly`. The files do not show how the FASTA file reached the Canu
folder, so they do not show which FASTA file was assembled.

## Script Overview
Script                                 | Purpose
-------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------
[index-bam.sh](index-bam.sh)           | Index the HG002 and CHM1 PacBio BAM files<br>with `samtools index`.
[extract-region.sh](extract-region.sh) | Extract the unaligned reads and the reads of<br>`chr3:195,568,702-197,736,719` from the CHM1<br>BAM file with `samtools view`.
[bam-to-fastq.sh](bam-to-fastq.sh)     | Convert the unaligned and region BAM files to<br>FASTQ with `bedtools bamtofastq`.
[fastq-to-fasta.sh](fastq-to-fasta.sh) | Convert the region FASTQ file to FASTA with `sed`.
[run-canu.sh](run-canu.sh)             | Call the Canu 2.1.1 image with a genome size<br>of 2,000,000 and a minimum read length of<br>800, without a `canu` command (see Notes).

## Requirements And Usage
The scripts run `samtools` 1.11, `bedtools` 2.29.2 and Canu 2.1.1 from
`quay.io/biocontainers` images with Singularity 3.7.0. Each call has the form
`singularity exec --containall --bind /exports docker://<image>`, and the
Singularity binary is named by its absolute path under
`/share/software/singularity/3.7.0/`. No script uses a Conda environment, and
`fastq-to-fasta.sh` uses `sed` without a container.

All five scripts ask Slurm for 25G of memory and 120 hours on the partitions
`all` and `highmem`. `index-bam.sh` and `extract-region.sh` ask for 5 CPUs and
run `samtools` with `-@ 4`. The other three scripts ask for 1 CPU.

The input and output files link the scripts in this order. The first four
work in `/exports/sasc/jboom/project-karoly/data/`.

1. `index-bam.sh` indexes `HG002_PacBio_GRCh38.bam` and
   `CHM1_PacBio_hg19.bam`.
2. `extract-region.sh` writes the unmapped reads (`-f 4`) of
   `CHM1_PacBio_hg19.bam` to `CHM1_PacBio_hg19_UNALIGNED.bam` and the reads of
   the region to `CHM1_PacBio_hg19_REGION.bam`.
3. `bam-to-fastq.sh` converts both new BAM files to FASTQ files of the same
   name.
4. `fastq-to-fasta.sh` converts `CHM1_PacBio_hg19_REGION.fastq` to
   `CHM1_PacBio_hg19_REGION.fasta`.
5. `run-canu.sh` reads `*.fasta` from
   `/exports/sasc/jboom/project-karoly-canu/data/` with `-pacbio-raw`, uses the
   prefix `karoly`, `genomeSize=2000000`, `minReadLength=800` and
   `useGrid=false`, and writes to `analysis/01_BIOWDL` in the same project
   folder. The call has no `canu` command after the image name; see Notes.

The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work
rather than commands that run in place. See [hpc.md](../../docs/hpc.md).

## Notes
- In `run-canu.sh` the image name is followed directly by `-p karoly`. There
  is no `canu` command, so Singularity would try to run `-p` in the image.
  See Script Review in [TODO.md](../../TODO.md).
- The BAM, FASTQ and FASTA files and the assembly are not in the folder.
- `HG002_PacBio_GRCh38.bam` is indexed, and no other script in the folder
  reads it. `CHM1_PacBio_hg19_UNALIGNED.fastq` is written, and no script
  reads it.
- The region spans 2,168,018 bases, and the genome size given to Canu is
  2,000,000.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.
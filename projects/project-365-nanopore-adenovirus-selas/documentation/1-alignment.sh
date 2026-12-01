#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="Alignment"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/overdracht/flair/Alignment.log
#SBATCH --error=/exports/sasc/jboom/overdracht/flair/Alignment.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py align \
    --reads /exports/sasc/jboom/overdracht/flair/sample.fastq \
    --genome /exports/sasc/jboom/overdracht/flair/reference.fa \
    --output /exports/sasc/jboom/overdracht/flair/output_prefix \
    --threads 6 \
    --nvrna \
    --version1.3 \
    --psl

# --minimap2 M        "path to minimap2 if not in $PATH"
# --output O          "output file name base (default: flair.aligned)"
# --threads T         "minimap2 number of threads (4)"
# --samtools SAM      "samtools executable path if not in $PATH"
# --chromsizes C      "chromosome sizes tab-separated file, used for converting
#                      sam to genome-browser compatible psl file"
# --nvrna             "specify this flag to use native-RNA specific alignment
#                      parameters for minimap2"
# --psl               "also output sam-converted psl"
# --version1.3        "specify if samtools version 1.3+"
# --quality QUALITY   "minimum MAPQ of read alignment to the genome (1)"

# --reads R [R ...]   "fastA/fastQ files of raw reads"
# --genome G          "fastA of reference genome, can be minimap2 indexed"
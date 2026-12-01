#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T0_align"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/T0_align.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/T0_align.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair align:
# ================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py align \
    --reads /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T0_fastq_pass.filtered.fastq \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T0/T0.aligned \
    --threads 6 \
    --nvrna \
    --version1.3 \
    --psl

# /exports/sasc/project-365-nanopore-adenovirus-selas/data/fastq_files/T0_fastq_pass.fastq.gz
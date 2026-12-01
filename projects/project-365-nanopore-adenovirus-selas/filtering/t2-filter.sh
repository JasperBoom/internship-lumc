#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T2_filter"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/logs/T2_filter.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/logs/T2_filter.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair align:
# ================
zcat /exports/sasc/project-365-nanopore-adenovirus-selas/data/fastq_files/T2_fastq_pass.fastq.gz | \
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanofilt:2.8.0--py_0 \
NanoFilt \
    --logfile /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/logs/T2.log \
    --length 50 \
    --maxlength 10000 \
    | gzip > /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T2_fastq_pass.filtered.fastq.gz
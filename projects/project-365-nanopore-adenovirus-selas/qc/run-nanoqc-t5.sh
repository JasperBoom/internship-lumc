#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="nanoQC_T5"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/nanoQC_T5.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/nanoQC_T5.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanoqc:0.9.4--py_0 \
nanoQC \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/nanoqc/T5 \
    --rna \
    /exports/sasc/project-365-nanopore-adenovirus-selas/data/fastq_files/T5_fastq_pass.fastq.gz
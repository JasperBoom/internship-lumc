#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="FastQC_T3"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/FastQC_T3.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/FastQC_T3.error
#SBATCH --time=240:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/fastqc:0.11.9--hdfd78af_1 \
fastqc \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/fastqc/T3 \
    --format fastq \
    --threads 4 \
    --extract \
    --dir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/fastqc/T3/temp \
    /exports/sasc/project-365-nanopore-adenovirus-selas/data/fastq_files/T3_fastq_pass.fastq.gz
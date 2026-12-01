#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="fastq_to_fasta"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=fastq_to_fasta.log
#SBATCH --error=fastq_to_fasta.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run sed:
sed \
    -n '1~4s/^@/>/p;2~4p' /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fastq \
    > /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fasta
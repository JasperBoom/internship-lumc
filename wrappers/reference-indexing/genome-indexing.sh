#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="genome_indexing"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=genome_indexing.log
#SBATCH --error=genome_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

genome_file="Mus_musculus.GRCm38.dna.primary_assembly.fa"

# Create genome index:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools faidx \
    ${genome_file}
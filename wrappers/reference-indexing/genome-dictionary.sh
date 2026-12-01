#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="genome_dictionary"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=genome_dictionary.log
#SBATCH --error=genome_dictionary.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

genome_file="Mus_musculus.GRCm38.dna.primary_assembly.fa"

# Create dictionary:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/picard:2.25.6--hdfd78af_0 \
picard CreateSequenceDictionary \
    R=${genome_file} \
    O=${genome_file}.dict
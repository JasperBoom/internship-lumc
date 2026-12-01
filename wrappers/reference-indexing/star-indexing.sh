#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="star_indexing"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=star_indexing.log
#SBATCH --error=star_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Generate star index:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/star:2.7.9a--h9ee0642_0 \
STAR \
    --runThreadN 6 \
    --runMode genomeGenerate \
    --limitGenomeGenerateRAM 40000000000 \
    --genomeDir star_index \
    --genomeFastaFiles Mus_musculus.GRCm38.dna.primary_assembly.fa \
    --sjdbGTFfile Mus_musculus.GRCm38.102.gtf
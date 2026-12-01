#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="hisat2_indexing"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=hisat2_indexing.log
#SBATCH --error=hisat2_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Get splice sites for hisat2:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/hisat2:2.2.1--h1b792b2_3 \
hisat2_extract_splice_sites.py \
    --verbose \
    Mus_musculus.GRCm38.102.gtf \
    > Mus_musculus.GRCm38.102.ss

# Get exons for hisat2:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/hisat2:2.2.1--h1b792b2_3 \
hisat2_extract_exons.py \
    --verbose \
    Mus_musculus.GRCm38.102.gtf \
    > Mus_musculus.GRCm38.102.exon
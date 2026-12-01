#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="index_bam"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=index_bam.log
#SBATCH --error=index_bam.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run index:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/HG002_PacBio_GRCh38.bam

# Run index:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam
#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="extract_region"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=extract_region.log
#SBATCH --error=extract_region.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Get unmapped reads:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools view \
    -@ 4 \
    -f 4 \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam

# Get region:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools view \
    -@ 4 \
    -h \
    -b \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam \
    chr3:195,568,702-197,736,719
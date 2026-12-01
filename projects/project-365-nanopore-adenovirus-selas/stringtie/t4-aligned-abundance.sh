#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T4_aligned_abundance"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T4_aligned_abundance.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T4_aligned_abundance.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/stringtie:2.1.7--h978d192_0 \
stringtie \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T4.aligned.sorted.bam \
    -G /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.aligned.isoforms.gtf \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_aligned/T4_aligned.gtf \
    -L \
    -v \
    -p 6 \
    -A /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_aligned/T4_aligned_abundance.tsv \
    --viral \
    -e
#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T2_corrected"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T2_corrected.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T2_corrected.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/stringtie:2.1.7--h978d192_0 \
stringtie \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T2.aligned.sorted.bam \
    -G /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.corrected.isoforms.gtf \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/output/T2_corrected/T2_corrected.gtf \
    -L \
    -v \
    -p 6 \
    -A /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/output/T2_corrected/T2_corrected_abundance.tsv \
    --viral
#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="prepDE"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/prepDE.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/prepDE.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Aligned:
/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/prepDE.py \
    --input=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/sample_list_aligned.txt \
    -g /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/gene_count_matrix_aligned.csv \
    -t /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/transcript_count_matrix_aligned.csv \
    --length=1300

# Corrected:
/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/prepDE.py \
    --input=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/sample_list_corrected.txt \
    -g /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/gene_count_matrix_corrected.csv \
    -t /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/transcript_count_matrix_corrected.csv \
    --length=1300
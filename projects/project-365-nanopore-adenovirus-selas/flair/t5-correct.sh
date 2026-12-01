#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T5_correct"
#SBATCH --mem=200G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T5_correct.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T5_correct.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair correct:
# ==================
python /exports/sasc/project-334-Thomaidou/src/41_flair/flair/flair.py \
    correct \
    --nvrna \
    --threads 6 \
    --window 10 \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/correct/w10/T5/T5.corrected \
    --print_check \
    --query /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T5/T5.aligned.bed \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \
    --gtf /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/AdV-lumc007_LUMC.gtf
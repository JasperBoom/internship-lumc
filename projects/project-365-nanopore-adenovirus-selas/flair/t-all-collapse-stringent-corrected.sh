#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="T_All_collapse_stringent_corrected"
#SBATCH --mem=400G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_collapse_stringent_corrected.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_collapse_stringent_corrected.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair collapse:
# ===================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py collapse \
    --gtf /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/AdV-lumc007_LUMC.gtf \
    --threads 5 \
    --keep_intermediate \
    --window 100 \
    --support 3 \
    --max_ends 2 \
    --quality 1 \
    --generate_map \
    --stringent \
    --temp_dir /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10 \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.corrected \
    --reads /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T.All.fastq.pass.filtered.fastq \
    --query /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/correct/w10/T.All.corrected.bed \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa
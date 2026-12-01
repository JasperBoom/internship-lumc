#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="get_gtf_file"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=get_gtf_file.log
#SBATCH --error=get_gtf_file.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon_create_GTF:
# =====================
talon_create_GTF \
    --db=sample_name.db \
    -b "hg38" \
    -a "gencode_v33" \
    --observed \
    --o=sample_name
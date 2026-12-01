#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="get_abundance_file"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=get_abundance_file.log
#SBATCH --error=get_abundance_file.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon_abundance:
# ====================
talon_abundance \
    --db=sample_name.db \
    -a "gencode_v33" \
    -b "hg38" \
    --o=sample_name
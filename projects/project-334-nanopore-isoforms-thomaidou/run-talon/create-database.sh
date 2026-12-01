#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="create_database"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=create_database.log
#SBATCH --error=create_database.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon_initialize_database:
# ==============================
talon_initialize_database \
    --f=gencode.v33.annotation.gtf \
    --g="hg38" \
    --a="gencode_v33" \
    --o=sample_name
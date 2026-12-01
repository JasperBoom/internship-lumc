#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_talon"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=run_talon.log
#SBATCH --error=run_talon.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon:
# ==========
talon \
    --f sample_name.csv \
    --db sample_name.db \
    --build "hg38" \
    --threads 5 \
    --o sample_name
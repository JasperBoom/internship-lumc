#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_pipeline"
#SBATCH --mem=100G
#SBATCH --cpus-per-task=20
#SBATCH --export=ALL
#SBATCH --output=run_pipeline.log
#SBATCH --error=run_pipeline.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run pipeline:
# =============
snakemake --use-conda -j 15 all

# Notes:
# conda create -n oxford
# conda activate oxford
# conda env update --file env.yml
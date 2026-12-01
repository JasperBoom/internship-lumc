#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_python"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_python.log
#SBATCH --error=run_python.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run python script:
/home/jboom/Temp/lumc-work-storage/pearson_correlation/fix_sample_names.py \
    --input "/home/jboom/Documents/project-335/HRD_scores.txt" \
    --count "/home/jboom/Documents/project-335/FPKM_CountTable.tsv"
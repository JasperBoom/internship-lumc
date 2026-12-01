#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="gsport"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=gsport.log
#SBATCH --error=gsport.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem,short

# Install gsport:
# ===============
# conda create -n gsport python=3.8
# pip install gsport

# Run gsport:
# ===========
gsport \
    -p 104350 \ # Project number.
    -a \ # All files.
    -t 5 # Number of threads.
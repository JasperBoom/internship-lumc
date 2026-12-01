#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="Correct"
#SBATCH --mem=200G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/overdracht/flair/Correct.log
#SBATCH --error=/exports/sasc/jboom/overdracht/flair/Correct.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Although the docker image for flair correct is available I was unable to fix
# a issue regarding temporary file space that is used during processing.
# Because of that I had to switch to a conda environment for this specific step.
# This can be installed using the env yaml file in misc in the flair repo.
# conda env create -f /exports/sasc/jboom/overdracht/flair/flair/misc/flair_conda_env.yaml

python /exports/sasc/jboom/overdracht/flair/flair/flair.py \
    correct \
    --nvrna \
    --threads 6 \
    --window 10 \
    --output /exports/sasc/jboom/overdracht/flair/output_prefix \
    --print_check \
    --query /exports/sasc/jboom/overdracht/flair/alignment_output.bed \
    --genome /exports/sasc/jboom/overdracht/flair/reference.fa \
    --gtf /exports/sasc/jboom/overdracht/flair/reference.gtf

# --chromsizes C      "chromosome sizes tab-separated file"
# --nvrna             "specify this flag to keep the strand of a read
#                      consistent after correction"
# --threads T         "splice site correction script number of threads (4)"
# --window W          "window size for correcting splice sites (W=10)"
# --output O          "output name base (default: flair)"
# --print_check       "print err.txt with step checking"

# --query Q           "uncorrected bed12 file"
# --genome G          "fastA of reference genome"

# --shortread J       "bed format splice junctions from short-read sequencing"
# --gtf F             "gtf annotation file"
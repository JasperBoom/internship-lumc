#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_canu"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_canu.log
#SBATCH --error=run_canu.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run canu:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/canu:2.1.1--he1b5a44_0 \
    -p karoly \
    -d /exports/sasc/jboom/project-karoly-canu/analysis/01_BIOWDL \
    genomeSize=2000000 \
    -pacbio-raw /exports/sasc/jboom/project-karoly-canu/data/*.fasta \
    useGrid=false \
    minReadLength=800
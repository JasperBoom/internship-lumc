#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="fix_headers"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=fix_headers.log
#SBATCH --error=fix_headers.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run fix_headers:
for flFastq in /exports/sasc/project-340-RNAseqArensFloor/data/*.fastq.gz
do
    flOutput="${flFastq::-9}_fixed.fastq"
    python3 /exports/sasc/project-340-RNAseqArensFloor/data/fix_headers.py \
        --input ${flFastq} \
        --output ${flOutput}
done
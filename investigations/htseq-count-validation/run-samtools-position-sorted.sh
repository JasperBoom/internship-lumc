#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_samtools_position_sorted"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_samtools_position_sorted.log
#SBATCH --error=run_samtools_position_sorted.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run samtools sort:
samtools sort \
    /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.bam \
    -o /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.bam
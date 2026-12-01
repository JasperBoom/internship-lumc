#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_samtools"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_samtools.log
#SBATCH --error=run_samtools.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run samtools:
samtools view -S \
    -b /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.sam \
    > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.bam
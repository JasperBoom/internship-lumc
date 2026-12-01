#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_htseq_position_sorted"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_htseq_position_sorted.log
#SBATCH --error=run_htseq_position_sorted.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run htseq-count:
htseq-count \
    -f bam \
    -r pos \
    -s reverse \
    /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.bam \
    /exports/genomes/species/H.sapiens/GRCh38_no_alt_analysis_set/annotation/features/ensembl_94/Homo_sapiens.GRCh38.94.correctedContigs.gtf \
    > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.tbl
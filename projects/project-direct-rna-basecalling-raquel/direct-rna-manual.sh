#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="direct_rna_manual"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=7
#SBATCH --export=ALL
#SBATCH --output=direct_rna_manual.log
#SBATCH --error=direct_rna_manual.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem

# Run guppy:
/exports/sasc/jboom/project-raquel/src/01_Basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --flowcell FLO-MIN106 \
    --kit SQK-RNA002 \
    -i /exports/sasc/jboom/project-raquel/data/Sequencing/DNA_RNA_Raquel \
    -s /exports/sasc/jboom/project-raquel/data/Basecalling/directRNAmanual \
    --num_callers 3 \
    --records_per_fastq 0 \
    --compress_fastq \
    --reverse_sequence true \
    --u_substitution false \
    --cpu_threads_per_caller 2 \
    --trim_strategy rna \
    --fast5_out \
    --qscore_filtering \
    --min_qscore 7 \
    --nested_output_folder
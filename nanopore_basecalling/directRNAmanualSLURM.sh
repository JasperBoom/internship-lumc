#!/usr/bin/env bash
#SBATCH --job-name="Guppy-Manual"
#SBATCH --mem=24G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/project-raquel/src/01_Basecalling/stderr_stdout_manual.log
#SBATCH --time=336:0:0

/exports/sasc/jboom/project-raquel/src/01_Basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --flowcell FLO-MIN106 \
    --kit SQK-RNA002 \
    -i /exports/sasc/jboom/project-raquel/data/Sequencing/DNA_RNA_Raquel \
    -s /exports/sasc/jboom/project-raquel/data/Basecalling/directRNAmanual \
    --num_callers 3 \
    --records_per_fastq 0 \
    --compress_fastq \ #
    --reverse_sequence true \ #
    --u_substitution false \ #
    --cpu_threads_per_caller 2 \
    --trim_strategy rna \
    --fast5_out \ #
    --qscore_filtering \ #
    --min_qscore 7 \ #
    --nested_output_folder #

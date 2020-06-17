#!/usr/bin/env bash
#SBATCH --job-name="Guppy-Methylation"
#SBATCH --mem=24G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/project-raquel/src/01_Basecalling/stderr_stdout_methylation.log
#SBATCH --time=336:0:0

/exports/sasc/jboom/project-raquel/src/01_Basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --config dna_r9.4.1_450bps_modbases_dam-dcm-cpg_hac_prom.cfg \
    -i /exports/sasc/jboom/project-raquel/data/Sequencing/DNA_RNA_Raquel \
    -s /exports/sasc/jboom/project-raquel/data/Basecalling/directRNAmethylation \
    --num_callers 3 \
    --records_per_fastq 0 \
    --compress_fastq \
    --fast5_out \
    --cpu_threads_per_caller 2 \
    --qscore_filtering \
    --min_qscore 7 \
    --nested_output_folder

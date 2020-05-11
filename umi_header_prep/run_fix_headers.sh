#!/usr/bin/env bash
#SBATCH --job-name="fix_headers"
#SBATCH --mem=6G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-340-RNAseqArensFloor/data/fix_headers.log
#SBATCH --time=120:0:0

for flFastq in /exports/sasc/project-340-RNAseqArensFloor/data/*.fastq.gz
do
    flOutput="${flFastq::-9}_fixed.fastq"
    python3 /exports/sasc/project-340-RNAseqArensFloor/data/fix_headers.py \
        --input ${flFastq} \
        --output ${flOutput}
done

#python3 /exports/sasc/project-340-RNAseqArensFloor/data/fix_headers.py \
#        --input /exports/sasc/project-340-RNAseqArensFloor/data/Floortje_Sample_11_S9_L001_R1_001.fastq.gz \
#        --output /exports/sasc/project-340-RNAseqArensFloor/data/Floortje_Sample_11_S9_L001_R1_001_fixed.fastq

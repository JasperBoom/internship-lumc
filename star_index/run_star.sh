#!/usr/bin/env bash
#SBATCH --job-name="STAR_index"
#SBATCH --mem=12G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-340-RNAseqArensFloor/src/01_BIOWDL/reference/star_index.log
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

STAR \
    --runThreadN 6 \
    --runMode genomeGenerate \
    --genomeDir /exports/sasc/project-340-RNAseqArensFloor/src/01_BIOWDL/reference/star \
    --genomeFastaFiles /exports/sasc/project-340-RNAseqArensFloor/src/01_BIOWDL/reference/Mus_musculus.GRCm38.dna.primary_assembly.fa \
    --sjdbGTFfile /exports/sasc/project-340-RNAseqArensFloor/src/01_BIOWDL/reference/Mus_musculus.GRCm38.99.gtf

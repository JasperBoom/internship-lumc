#!/usr/bin/env bash
#SBATCH --job-name="genome_index"
#SBATCH --mem=5G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/genome_indexing.log
#SBATCH --error=genome_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

/share/software/singularity/3.6.3/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.10--h9402c20_2 \
samtools faidx \
    /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.dna.primary_assembly.plusEBV.fa

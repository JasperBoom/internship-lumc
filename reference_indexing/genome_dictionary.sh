#!/usr/bin/env bash
#SBATCH --job-name="genome_dictionary"
#SBATCH --mem=5G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/genome_dictionary.log
#SBATCH --error=genome_dictionary.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

/share/software/singularity/3.6.3/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/picard:2.23.2--0 \
picard CreateSequenceDictionary \
    R=/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.dna.primary_assembly.plusEBV.fa \
    O=/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.dna.primary_assembly.plusEBV.fa.dict

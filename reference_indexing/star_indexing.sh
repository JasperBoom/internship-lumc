#!/usr/bin/env bash
#SBATCH --job-name="STAR_index"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/star_indexing.log
#SBATCH --error=star_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

/share/software/singularity/3.6.3/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/star:2.7.5a--0 \
STAR \
    --runThreadN 6 \
    --runMode genomeGenerate \
    --limitGenomeGenerateRAM 40000000000 \
    --genomeDir /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/star_index \
    --genomeFastaFiles /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.dna.primary_assembly.plusEBV.fa \
    --sjdbGTFfile /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.101.plusEBV.gtf

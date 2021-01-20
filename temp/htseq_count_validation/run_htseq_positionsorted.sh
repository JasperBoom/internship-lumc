#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N HTSEQ_POSITIONSORTED
#$ -l h_vmem=40G
#$ -pe BWA 4
#$ -V
#$ -j Y

htseq-count \
    -f bam \
    -r pos \
    -s reverse \
    /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.bam \
    /exports/genomes/species/H.sapiens/GRCh38_no_alt_analysis_set/annotation/features/ensembl_94/Homo_sapiens.GRCh38.94.correctedContigs.gtf \
    > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.tbl

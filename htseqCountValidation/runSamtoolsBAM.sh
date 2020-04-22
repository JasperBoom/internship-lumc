#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N SAMTOOLS_BAM
#$ -l h_vmem=40G
#$ -pe BWA 4
#$ -V
#$ -j Y

samtools view -S \
    -b /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.sam > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.bam

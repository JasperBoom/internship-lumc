#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N SAMTOOLS_NAMESORTING
#$ -l h_vmem=40G
#$ -pe BWA 4
#$ -V
#$ -j Y

samtools sort \
    -n /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.bam \
    -o /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_NAMESORTED.bam

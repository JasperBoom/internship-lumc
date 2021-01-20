#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N HISAT2
#$ -l h_vmem=40G
#$ -pe BWA 4
#$ -V
#$ -j Y

hisat2 \
    -p 4 \
    -x /exports/sasc/project-307-KarolyRNAseq/src/01_BIOWDL/reference/hisat2 \
    -1 /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/cutadapt_EGAR00001508561_SARC002.R1.fastq.gz \
    -2 /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/cutadapt_EGAR00001508561_SARC002.R1.fastq.gz \
    -S /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.sam \
    --rg-id rg1 \
    --rg "SM:SARC002" \
    --rg "LB:lib1" \
    --rg "PL:illumina" \
    --dta

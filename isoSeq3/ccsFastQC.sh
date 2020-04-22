#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N FASTQC_CCS
#$ -l h_vmem=16G
#$ -pe BWA 4
#$ -V
#$ -j Y

#---------------------------

fastqc -o /exports/sasc/project-293-RNAseqJurrien/talon/meta/fastqcCCS \
       -f bam \
       -t 4 \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_12_february_2019.ccs.bam \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_27_large_t_antigen.ccs.bam \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam

#---------------------------

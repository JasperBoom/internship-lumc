#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N FASTQC_SUBREADS
#$ -l h_vmem=100G
#$ -pe BWA 5
#$ -V
#$ -j Y

#---------------------------

fastqc -o /exports/sasc/project-293-RNAseqJurrien/talon/meta/fastqcSubreads \
       -f bam \
       -t 5 \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-12-february-2019.subreads.bam \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-27-large-T-antigen.subreads.bam \
       /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-4-march-2018.subreads.bam

#---------------------------

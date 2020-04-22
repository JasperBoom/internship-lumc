#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N CCS
#$ -l h_vmem=16G
#$ -pe BWA 4
#$ -V
#$ -j Y

#---------------------------

ccs --min-rq 0.9 \
    --report-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/reportFileMarch.txt \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/logFileMarch.txt \
    --log-level INFO \
    --num-threads 4 \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-4-march-2018.subreads.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam

#---------------------------

ccs --min-rq 0.9 \
    --report-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/reportFileAntigen.txt \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/logFileAntigen.txt \
    --log-level INFO \
    --num-threads 4 \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-27-large-T-antigen.subreads.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_27_large_t_antigen.ccs.bam

#---------------------------

ccs --min-rq 0.9 \
    --report-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/reportFileFebruary.txt \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/logFileFebruary.txt \
    --log-level INFO \
    --num-threads 4 \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-12-february-2019.subreads.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_12_february_2019.ccs.bam

#---------------------------

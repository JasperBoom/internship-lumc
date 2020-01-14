#!/bin/bash
#$ -S /bin/bash
#$ -N CCS_RUN
#$ -l h_vmem=5G
#$ -pe BWA 2
#$ -V
#$ -j Y

ccs /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-4-march-2018.subreads.bam /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.ccs.bam --min-rq 0.9 2>&1 | tee march_ccs.log
ccs /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-27-large-T-antigen.subreads.bam /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.ccs.bam --min-rq 0.9 2>&1 | tee antigen_ccs.log
ccs /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-12-february-2019.subreads.bam /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.ccs.bam --min-rq 0.9 2>&1 | tee february_ccs.log

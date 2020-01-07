#!/bin/bash
#$ -S /bin/bash
#$ -N REFINE_RUN
#$ -l h_vmem=5G
#$ -pe BWA 2
#$ -V
#$ -j Y

isoseq3 refine /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.fl.forward_5p--reverse_3p.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.flnc.bam 2>&1 | tee february_refine.log
isoseq3 refine /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.fl.forward_5p--reverse_3p.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.flnc.bam 2>&1 | tee antigen_refine.log
isoseq3 refine /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.fl.forward_5p--reverse_3p.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.flnc.bam 2>&1 | tee march_refine.log

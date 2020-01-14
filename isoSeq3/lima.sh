#!/bin/bash
#$ -S /bin/bash
#$ -N LIMA_RUN
#$ -l h_vmem=5G
#$ -pe BWA 2
#$ -V
#$ -j Y

lima /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.ccs.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.fl.bam --isoseq --peek-guess 2>&1 | tee march_lima.log
lima /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.ccs.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.fl.bam --isoseq --peek-guess 2>&1 | tee antigen_lima.log
lima /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.ccs.bam /exports/sasc/jboom/project-jurrien/data/LargeT/primer_jurrien.fasta /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.fl.bam --isoseq --peek-guess 2>&1 | tee february_lima.log

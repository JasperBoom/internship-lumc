#!/bin/bash
#$ -S /bin/bash
#$ -N GET_FASTQ
#$ -l h_vmem=10G
#$ -pe BWA 2
#$ -V
#$ -j Y

bedtools bamtofastq -i /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.flnc.bam -fq /exports/sasc/jboom/project-jurrien/data/LargeT/fastq/february_2019.fastq

bedtools bamtofastq -i /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.flnc.bam -fq /exports/sasc/jboom/project-jurrien/data/LargeT/fastq/antigen.fastq

bedtools bamtofastq -i /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.flnc.bam -fq /exports/sasc/jboom/project-jurrien/data/LargeT/fastq/march_2018.fastq

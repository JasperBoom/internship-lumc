#!/bin/bash
#$ -S /bin/bash
#$ -N EXTRACT_READS
#$ -l h_vmem=5G
#$ -pe BWA 2
#$ -V
#$ -j Y

bam2fastx --fasta -o /exports/sasc/jboom/project-jurrien/data/test.fasta /exports/sasc/jboom/project-jurrien/data/sample_1_12_february_2019.ccs.bam

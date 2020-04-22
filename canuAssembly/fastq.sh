#!/usr/bin/env bash
#$ -S /bin/bash
#$ -q all.q
#$ -N bedtools
#$ -l h_vmem=12G
#$ -cwd
#$ -j Y
#$ -V
#$ -pe BWA 4

# Bam to fastq
bedtools bamtofastq \
    -i /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.bam \
    -fq /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.fastq

# Bam to fastq
bedtools bamtofastq \
    -i /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.bam \
    -fq /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fastq

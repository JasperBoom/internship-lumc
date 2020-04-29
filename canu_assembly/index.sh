#!/usr/bin/env bash
#$ -S /bin/bash
#$ -q all.q
#$ -N index
#$ -l h_vmem=12G
#$ -cwd
#$ -j Y
#$ -V
#$ -pe BWA 4

# Index bam file
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/HG002_PacBio_GRCh38.bam

# Index bam file
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam

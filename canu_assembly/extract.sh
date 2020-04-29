#!/usr/bin/env bash
#$ -S /bin/bash
#$ -q all.q
#$ -N karoly_extract
#$ -l h_vmem=12G
#$ -cwd
#$ -j Y
#$ -V
#$ -pe BWA 4

# Get unmapped reads
samtools view \
    -@ 4 \
    -f 4 \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam

# Get region
samtools view \
    -@ 4 \
    -h \
    -b \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam \
    chr3:195,568,702-197,736,719

#!/usr/bin/env bash
#$ -S /bin/bash
#$ -q all.q
#$ -N sed
#$ -l h_vmem=12G
#$ -cwd
#$ -j Y
#$ -V
#$ -pe BWA 4

# Fastq to fasta
sed -n '1~4s/^@/>/p;2~4p' /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fastq > /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fasta

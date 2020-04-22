#!/usr/bin/env bash
#$ -S /bin/bash
#$ -q all.q
#$ -N canu
#$ -l h_vmem=25G
#$ -cwd
#$ -j Y
#$ -V
#$ -pe BWA 4

# Run canu
/exports/sasc/jboom/project-karoly-canu/src/01_BIOWDL/canu-1.8/Linux-amd64/bin/canu \
    -p karoly \
    -d /exports/sasc/jboom/project-karoly-canu/analysis/01_BIOWDL \
    genomeSize=2000000 \
    -pacbio-raw /exports/sasc/jboom/project-karoly-canu/data/*.fasta \
    useGrid=false \
    minReadLength=800

#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Run whole process:
set -e

source /exports/sasc/jboom/miniconda3/bin/activate umi

INPUTDIR=/exports/sasc/project-368-AnishKanhai/data/104350
OUTPUTDIR=/exports/sasc/project-368-AnishKanhai/data/104350_UMI
LOGDIR=/exports/sasc/project-368-AnishKanhai/data/104350_LOGS
mkdir -p $OUTPUTDIR $LOGDIR

for IN_R1 in $(ls $INPUTDIR/*R1*); do
    BASENAME=$(basename ${IN_R1} _R1.fastq.gz)
    echo BASENAME: $BASENAME
    IN_R2=$INPUTDIR/$BASENAME"_R2.fastq.gz"
    IN_R3=$INPUTDIR/$BASENAME"_R3.fastq.gz"

    ls $IN_R1 $IN_R2 $IN_R3

    OUT_R1=$OUTPUTDIR/$BASENAME"_R1.fastq.gz"
    OUT_R3=$OUTPUTDIR/$BASENAME"_R3.fastq.gz"

    command_1="umi_tools extract --bc-pattern=NNNNNNN --stdin=${IN_R2} --read2-in=${IN_R1} --stdout=${OUT_R1} --read2-stdout"
    command_2="umi_tools extract --bc-pattern=NNNNNNN --stdin=${IN_R2} --read2-in=${IN_R3} --stdout=${OUT_R3} --read2-stdout"

    sbatch \
    --job-name="UMI_TO_HEADERS" \
    --error=$LOGDIR/$BASENAME"_R1.fastq.gz-"%j.err \
    --output=$LOGDIR/$BASENAME"_R1.fastq.gz-"%j.out \
    --time=24:00:00 \
    --cpus-per-task=1 \
    --mem=15G \
    --export=ALL \
    --partition=all,highmem,short \
    --wrap "${command_1}"

    sbatch \
    --job-name="UMI_TO_HEADERS" \
    --error=$LOGDIR/$BASENAME"_R3.fastq.gz-"%j.err \
    --output=$LOGDIR/$BASENAME"_R3.fastq.gz-"%j.out \
    --time=24:00:00 \
    --cpus-per-task=1 \
    --mem=15G \
    --export=ALL \
    --partition=all,highmem,short \
    --wrap "${command_2}"
done
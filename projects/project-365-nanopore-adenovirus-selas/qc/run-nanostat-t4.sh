#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="NanoStat_T4"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoStat_T4.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoStat_T4.error
#SBATCH --time=240:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanostat:1.5.0--py_0 \
NanoStat \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/nanostat/T4 \
    --prefix "T4_" \
    --name "NanoStat" \
    --threads 4 \
    --summary /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T4.txt
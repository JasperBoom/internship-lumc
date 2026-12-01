#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="NanoComp_T_All"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoComp_T_All.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoComp_T_All.error
#SBATCH --time=240:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanocomp:1.15.0--pyhdfd78af_0 \
NanoComp \
    --threads 4 \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/nanocomp \
    --prefix "T_All_" \
    --verbose \
    --raw \
    --tsv_stats \
    --format "png" \
    --names "T0" "T1" "T2" "T3" "T4" "T5" \
    --summary /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T0.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T1.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T2.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T3.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T4.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T5.txt
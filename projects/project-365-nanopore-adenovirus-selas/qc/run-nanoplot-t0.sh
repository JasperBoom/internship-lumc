#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="NanoPlot_T0"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoPlot_T0.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/NanoPlot_T0.error
#SBATCH --time=240:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanoplot:1.38.0--pyhdfd78af_0 \
NanoPlot \
    --threads 4 \
    --verbose \
    --raw \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/nanoplot/T0 \
    --prefix "T0_" \
    --tsv_stats \
    --info_in_report \
    --N50 \
    --title "Sample T0" \
    --summary /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T0.txt
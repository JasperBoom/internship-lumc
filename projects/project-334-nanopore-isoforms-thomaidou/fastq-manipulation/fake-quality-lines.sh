#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="fake_quality_lines"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=fake_quality_lines.log
#SBATCH --error=fake_quality_lines.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Add fake quality lines to a fasta file:
dirName="/exports/sasc/project-334-Thomaidou/src/21_centrifuge_virome_h+v+c_sars_cov_2/data/*.fasta"

for fileName in ${dirName}
do
    awk 'BEGIN {RS = ">" ; FS = "\n"} NR > 1 {print "@"$1"\n"$2"\n+"; for(c=0;c<length($2);c++) printf "H"; printf "\n"}' ${fileName} \
        > "${fileName%?}q"
done
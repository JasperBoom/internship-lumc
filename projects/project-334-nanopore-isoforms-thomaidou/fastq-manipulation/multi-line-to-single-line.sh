#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="multi_line_to_single_line"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=multi_line_to_single_line.log
#SBATCH --error=multi_line_to_single_line.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Change a fasta file from multi line nulceotides to a single line:
dirName="/exports/sasc/project-334-Thomaidou/src/21_centrifuge_virome_h+v+c_sars_cov_2/data/*.fa"

for fileName in ${dirName}
do
    awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' \
        < ${fileName} \
        > "${fileName}sta"
done
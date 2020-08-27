#!/usr/bin/env bash

dirName="/exports/sasc/project-334-Thomaidou/src/21_centrifuge_virome_h+v+c_sars_cov_2/data/*.fasta"

for fileName in ${dirName}
do
    awk 'BEGIN {RS = ">" ; FS = "\n"} NR > 1 {print "@"$1"\n"$2"\n+"; for(c=0;c<length($2);c++) printf "H"; printf "\n"}' ${fileName} > "${fileName%?}q"
done

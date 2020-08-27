#!/usr/bin/env bash

dirName="/exports/sasc/project-334-Thomaidou/src/21_centrifuge_virome_h+v+c_sars_cov_2/data/*.fa"

for fileName in ${dirName}
do
    awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' < ${fileName} > "${fileName}sta"
done

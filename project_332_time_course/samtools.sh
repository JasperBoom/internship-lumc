#!/usr/bin/env bash

# Mouse PMP22: ENSMUSG00000018217: 11 - 63128982 - 63159547
# Human PMP22: ENSG00000109099: PMP22_contig - 300005 - 335554

for line in */* ; do
    if [[ "${line}" == *.markdup.bam ]]
    then
        echo "${line}" >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
        echo "Mouse" >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
        samtools view "${line}" 11:63128982-63159547 | wc -l >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
        echo "Human" >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
        samtools view "${line}" PMP22_contig:300005-335554 | wc -l >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
        echo " " >> /exports/sasc/project-332-RNAseqFrank/analysis/14_rerun_biowdl_pmp22/samples/PMP22.txt
    fi
done


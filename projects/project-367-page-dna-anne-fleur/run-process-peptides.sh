#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

python /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/process_peptides.py \
    --input /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/small_test_set.fastq \
    --start "CCTTTAGTGGTACCTTTCTATTCTCACTCT" \
    --end "GGTGGAGGT" \
    > small_test_set.peptides.txt

echo -e "Peptide\\tCount" > small_test_set.peptides.counts.tsv
cat small_test_set.peptides.txt | sort | uniq -c | awk '{print $2"\t"$1}' >> small_test_set.peptides.counts.tsv
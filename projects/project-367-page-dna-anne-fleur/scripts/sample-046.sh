#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Sample 046:
python /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/process_peptides.py \
    --input /exports/sasc/project-367-Page-DNA-AnneFleur/data/NGS_data/HVFVFDSXY_104281-001-046_CTTGCCGA_L003_R1.fastq \
    --start "CCTTTAGTGGTACCTTTCTATTCTCACTCT" \
    --end "GGTGGAGGT" \
    > /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-046_CTTGCCGA_L003_R1.peptides.txt

echo -e "Peptide\\tCount" \
    > /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-046_CTTGCCGA_L003_R1.peptides.counts.tsv

cat /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-046_CTTGCCGA_L003_R1.peptides.txt | sort | uniq -c | awk '{print $2"\t"$1}' \
    >> /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-046_CTTGCCGA_L003_R1.peptides.counts.tsv
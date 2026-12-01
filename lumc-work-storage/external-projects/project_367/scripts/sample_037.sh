#!/usr/bin/env bash

# Copyright (C) 2018 Jasper Boom

# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License version 3 as
# published by the Free Software Foundation.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.

# You should have received a copy of the GNU Affero General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.

# Sample 037:
python /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/process_peptides.py \
    --input /exports/sasc/project-367-Page-DNA-AnneFleur/data/NGS_data/HVFVFDSXY_104281-001-037_AGATCGAG_L003_R1.fastq \
    --start "CCTTTAGTGGTACCTTTCTATTCTCACTCT" \
    --end "GGTGGAGGT" \
    > /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-037_AGATCGAG_L003_R1.peptides.txt

echo -e "Peptide\\tCount" \
    > /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-037_AGATCGAG_L003_R1.peptides.counts.tsv

cat /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-037_AGATCGAG_L003_R1.peptides.txt | sort | uniq -c | awk '{print $2"\t"$1}' \
    >> /exports/sasc/project-367-Page-DNA-AnneFleur/analysis/02_ngs_data/counts/HVFVFDSXY_104281-001-037_AGATCGAG_L003_R1.peptides.counts.tsv

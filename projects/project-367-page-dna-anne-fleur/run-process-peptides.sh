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

python /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/process_peptides.py \
    --input /exports/sasc/project-367-Page-DNA-AnneFleur/src/02_ngs_data/small_test_set.fastq \
    --start "CCTTTAGTGGTACCTTTCTATTCTCACTCT" \
    --end "GGTGGAGGT" \
    > small_test_set.peptides.txt

echo -e "Peptide\\tCount" > small_test_set.peptides.counts.tsv
cat small_test_set.peptides.txt | sort | uniq -c | awk '{print $2"\t"$1}' >> small_test_set.peptides.counts.tsv

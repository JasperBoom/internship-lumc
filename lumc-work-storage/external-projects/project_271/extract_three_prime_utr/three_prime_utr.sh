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

#########################
# Get three prime transcripts:
#########################
cat /exports/genomes/species/H.sapiens/GRCh38_no_alt_analysis_set/annotation/features/ensembl_94/Homo_sapiens.GRCh38.94.correctedContigs.gtf \
    | grep "three_prime_utr" \
    > /exports/sasc/jboom/three_prime_utr_ensembl_94.txt

#########################
# Isolate transcript meta data:
#########################
grep \
    -o 'transcript_id.*;' /exports/sasc/jboom/three_prime_utr_ensembl_94.txt \
    > /exports/sasc/jboom/three_prime_utr_ensembl_94_just_ids.txt

########################
# Isolate transcript id:
########################
while read line;
do
    echo ${line} | cut -f1 -d ";"
done <"/exports/sasc/jboom/three_prime_utr_ensembl_94_just_ids.txt"

#####################
# Isolate ensembl id:
#####################
while read line;
do
    one=${line:15}
    echo ${one::-1}
done <"/exports/sasc/jboom/three_prime_utr_ensembl_94_just_ids_first_filter.txt"

#########################
# Sort and get unique lines:
#########################
sort /exports/sasc/jboom/three_prime_utr_ensembl_94_final.txt \
    | uniq -u \
    > /exports/sasc/jboom/three_prime_utr_ensembl_94_unique.txt

#########################
# Additional information:
# 
#########################

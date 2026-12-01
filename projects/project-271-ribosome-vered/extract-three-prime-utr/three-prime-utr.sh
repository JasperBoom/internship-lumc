#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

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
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

#####################
# Install motif scan:
#####################
pip install -U motifscan

#######################
# Set genome directory:
#######################
motifscan config \
    --set-default-genome /exports/sasc/project-271-VeredRibosome/src/09_motifscan/genomes

######################
# Set motif directory:
######################
motifscan config \
    --set-default-motif /exports/sasc/project-271-VeredRibosome/src/09_motifscan/motifs

######################
# Install genome data:
######################
motifscan genome \
    --install \
    --name hg38 \
    --remote hg38 \
    --database ucsc \
    --clean

#####################
# Install motif data:
#####################
motifscan motif \
    --install \
    --name motifs_hg38 \
    --remote vertebrates_non-redundant \
    --database jaspar_core \
    --threads 1

###################
# Build motif data:
###################
motifscan motif \
    --build motifs_hg38 \
    --genome hg38 \
    --n-random 1000000 \
    --n-repeat 1 \
    --max-n 0 \
    --threads 1

################
# Run motifscan:
################
motifscan scan \
    -i /exports/sasc/project-271-VeredRibosome/src/09_motifscan/reference/Homo_sapiens.GRCh38.94.correctedContigs.three_prime_utr.bed \
    -f bed \
    --motif motifs_hg38 \
    --genome hg38 \
    -p 1e-4 \
    --window-size 0 \
    --strand both \
    --threads 1 \
    --output-dir /exports/sasc/project-271-VeredRibosome/src/09_motifscan/test_one \
    --site

######################
# Ensemble gtf to bed:
######################
grep -P "\tthree_prime_utr\t" /exports/sasc/project-271-VeredRibosome/src/09_motifscan/reference/Homo_sapiens.GRCh38.94.correctedContigs.gtf | cut -f1,4,5,7,9 | \
    sed 's/[[:space:]]/\t/g' | sed 's/[;|"]//g' | \
    awk -F $'\t' 'BEGIN { OFS=FS } { print $1,$2-1,$3,$10,".",$4,$14,$16,$18 }' | \
    sort -k1,1 -k2,2n > /exports/sasc/project-271-VeredRibosome/src/09_motifscan/Homo_sapiens.GRCh38.94.bed

#########################
# Additional information:
#     Change "three_prime_utr" to "transcript" or "gene" for example.
#     https://bioinformatics.sciberg.com/2018/10/15/converting-gtf-file-into-bed-file/
#########################

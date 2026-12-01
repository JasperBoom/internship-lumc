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

#######################
# Get three prime utrs:
#######################
cat /home/jboom/lumc-work-storage/project_271/manual_motif_finding/reference/Homo_sapiens.GRCh38.94.correctedContigs.gtf \
    | grep "three_prime_utr" \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/Homo_sapiens.GRCh38.94.three.prime.utr.gtf

#####################
# Run python script:
#####################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/generate_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/Homo_sapiens.GRCh38.94.three.prime.utr.gtf \
    --one True \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.gtf

#########################
# Sort and extract unique three prime utr regions:
#########################
sort \
    -k 7,7 \
    /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.gtf \
    | uniq --skip-fields=6 \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.gtf

#########################
# Replace at signs with tabs:
#########################
while read line;
do
    echo ${line} | tr "@" "\t" >> /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.gtf
done </home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.gtf

#########################
# Reorder colums in gtf file:
#########################
awk '{print $7,$2,$3,$8,$9,$4,$5,$6,$1}' /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.gtf \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.gtf

#########################
# Replace spaces with tabs:
#########################
while read line;
do
    echo ${line} | tr " " "\t" >> /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.gtf
done </home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.gtf

#########################
# Replace and signs with spaces:
#########################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/generate_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.gtf \
    --two True \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.andsign.gtf

#########################
# Sort the gtf using igv tools:
#########################
Use igv tools.

#########################
# Replace three_prime_utr with transcript:
#########################
cat /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.andsign.sorted.gtf \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.andsign.sorted.gffread.gtf

sed -i 's/three_prime_utr/transcript/g' /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.andsign.sorted.gffread.gtf

#########################
# Use gffread to extract reads of three prime utr:
#########################
/home/jboom/lumc-work-storage/project_271/manual_motif_finding/gffread/gffread \
    /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.utr.reorganize.uniq.atsign.reordered.spaces.andsign.sorted.gffread.gtf \
    -g /home/jboom/lumc-work-storage/project_271/manual_motif_finding/reference/reference.fa \
    -w /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/Homo_sapiens.GRCh38.94.three.prime.utr.fasta \
    -v

#########################
# Multi line to single line fasta:
#########################
awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' \
    < "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/Homo_sapiens.GRCh38.94.three.prime.utr.fasta" \
    > "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/homo.sapiens.grch38.94.three.prime.utr.single.line.fasta"

#########################
# Run python motif script:
#########################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/check_motifs.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/homo.sapiens.grch38.94.three.prime.utr.single.line.fasta \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/three.prime.motifs.gtf

python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/check_motifs.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/genomic_approach/test.fasta

#########################
# Additional information:
# 
#########################

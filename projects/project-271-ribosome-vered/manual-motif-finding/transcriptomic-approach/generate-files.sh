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
# Remove first couple of lines from gtf:
#########################
Use nano

#########################
# Transform transcript name fields:
#########################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/generate_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/reference/Homo_sapiens.GRCh38.103.sorted.gtf \
    --one True \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.gtf

#########################
# Get transcript sequences (transcriptome):
#########################
/home/jboom/lumc-work-storage/project_271/manual_motif_finding/gffread/gffread \
    /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.gtf \
    -g /home/jboom/lumc-work-storage/project_271/manual_motif_finding/reference/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    -w /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.transcripts.fa \
    -F \
    -v

#########################
# Extract three_prime_utr regions from gtf:
#########################
cat /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.gtf \
    | grep "three_prime_utr" \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gtf

#########################
# Replace three_prime_utr with transcript:
#########################
cat /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gtf \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.gtf

sed -i 's/three_prime_utr/transcript/g' /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.gtf

#########################
# Sort the gtf using igv tools:
#########################
Use igv tools.

/home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.sorted.gtf

#########################
# Use gffread to extract reads of three prime utr:
#########################
/home/jboom/lumc-work-storage/project_271/manual_motif_finding/gffread/gffread \
    /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.sorted.gtf \
    -g /home/jboom/lumc-work-storage/project_271/manual_motif_finding/reference/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    -w /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.sorted.fa \
    -v

#########################
# Multi line to single line fasta:
#########################
awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' \
    < "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.transcripts.fa" \
    > "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.transcripts.single.line.fa"

#########################
# Multi line to single line fasta:
#########################
awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' \
    < "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.gffread.sorted.fa" \
    > "/home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.single.line.fa"

#########################
# Count three_prime_length:
#########################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/generate_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.single.line.fa \
    --two True \
    > ensembl.103.three.prime.utr.single.line.lengths.tbl

#################
# Process motifs:
#################
python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/check_motifs.py \
    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.transcripts.single.line.fa \
    --length /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.single.line.lengths.tbl \
    > /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/motif_positions_AATAAA_CCYTCY_CWGGYC.gtf

#python3 /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/check_motifs.py \
#    --input /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/test.fa \
#    --length /home/jboom/lumc-work-storage/project_271/manual_motif_finding/transcriptomic_approach/ensembl.103.three.prime.utr.single.line.lengths.tbl

#########################
# Additional information:
# 
#########################

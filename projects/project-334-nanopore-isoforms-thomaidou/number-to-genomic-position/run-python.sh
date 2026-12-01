#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Run number_to_genomic_position on table 2:
# ==========================================
/home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/number_to_genomic_position.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/Table2.csv \
    -a /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/Homo_sapiens.GRCh38.99.gtf \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/filteredAnnotationFileV99.csv \
    -s "DOWNLOAD"

# Run number_to_genomic_position on table 5:
# ==========================================
/home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/number_to_genomic_position.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/Table5.csv \
    -a /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/read_threshold_10_talon.sorted.gtf \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/filteredAnnotationFileTALON.csv \
    -s "TALON"
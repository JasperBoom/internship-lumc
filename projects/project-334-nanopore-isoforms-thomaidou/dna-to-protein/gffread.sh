#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

##############
# Run gffread:
##############
/home/jboom/Downloads/gffread-0.11.8.Linux_x86_64/gffread \
    /home/jboom/Temp/lumc-work-storage/dna_to_protein/TALON_Transcript_Filtered.gtf \
    -g /home/jboom/Temp/lumc-work-storage/dna_to_protein/GRCh38.fasta \
    -w /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta
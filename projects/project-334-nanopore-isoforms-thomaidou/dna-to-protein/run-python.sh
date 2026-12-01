#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#########################
# Run dna_to_protein control:
#########################
/home/jboom/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/for_translation_control_nanopore \
    -d /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/control_nanopore.csv

#########################
# Run dna_to_protein cytokines:
#########################
/home/jboom/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/for_translation_cyto_nanopore \
    -d /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/cytokines_nanopore.csv
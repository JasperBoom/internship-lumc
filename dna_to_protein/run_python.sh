#!/usr/bin/env bash

~/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i ~/Downloads/new_translation_script/for_translation_control \
    -d ~/Temp/lumc-work-storage/dna_to_protein/gffread.fasta \
    -o ~/Temp/lumc-work-storage/dna_to_protein/control.csv

~/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i ~/Downloads/new_translation_script/for_translation_cytokines \
    -d ~/Temp/lumc-work-storage/dna_to_protein/gffread.fasta \
    -o ~/Temp/lumc-work-storage/dna_to_protein/cytokines.csv

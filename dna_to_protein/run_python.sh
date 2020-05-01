#!/usr/bin/env bash

/home/jboom/Documents/NucleotideToAminoacids/dna_to_protein.py \
    -i /home/jboom/Documents/NucleotideToAminoacids/for_translation_control \
    -d /home/jboom/Documents/NucleotideToAminoacids/gffread.fasta \
    -o /home/jboom/Documents/NucleotideToAminoacids/control.csv

/home/jboom/Documents/NucleotideToAminoacids/dna_to_protein.py \
    -i /home/jboom/Documents/NucleotideToAminoacids/for_translation_cytokines \
    -d /home/jboom/Documents/NucleotideToAminoacids/gffread.fasta \
    -o /home/jboom/Documents/NucleotideToAminoacids/cytokines.csv

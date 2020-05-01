#!/usr/bin/env bash

gffread \
    /home/jboom/Documents/NucleotideToAminoacids/Homo_sapiens.GRCh38.99.gtf \
    -g /home/jboom/Documents/NucleotideToAminoacids/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    -w /home/jboom/Documents/NucleotideToAminoacids/gffread.fasta

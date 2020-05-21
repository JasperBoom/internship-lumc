#!/usr/bin/env bash

~/Downloads/gffread-0.11.8.Linux_x86_64/gffread \
    ~/Temp/lumc-work-storage/dna_to_protein/Homo_sapiens.GRCh38.99.gtf \
    -g ~/Temp/lumc-work-storage/dna_to_protein/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    -w ~/Temp/lumc-work-storage/dna_to_protein/gffread.fasta

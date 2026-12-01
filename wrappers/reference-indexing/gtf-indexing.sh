#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

gtf_file="Mus_musculus.GRCm38.102"

# Download gtfToGenePred:
wget http://hgdownload.cse.ucsc.edu/admin/exe/linux.x86_64/gtfToGenePred

# Fix permissions:
chmod 777 gtfToGenePred

# Run gtfToGenePred:
gtfToGenePred \
    -genePredExt \
    ${gtf_file}.gtf \
    genePredFile.file

# Isolate correct columns:
awk 'BEGIN { OFS="\t"} {print $12, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10}' genePredFile.file \
    > ${gtf_file}.refflat
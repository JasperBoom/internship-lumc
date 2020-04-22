#!/usr/bin/env bash

# Get genePred file
gtfToGenePred \
    -genePredExt \
    file.gtf \
    genePredFile.file

# Isolate correct columns for refflat
awk 'BEGIN { OFS="\t"} {print $12, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10}' genePredFile.file > refflatFile.refflat

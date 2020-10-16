#!/usr/bin/env bash

/exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/gtfToGenePred \
    -genePredExt \
    /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.101.plusEBV.gtf \
    /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/genePredFile.file

awk 'BEGIN { OFS="\t"} {print $12, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10}' /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/genePredFile.file > /exports/sasc/project-355-RNAseq-Centrifuge-Knevel/data/reference/Homo_sapiens.GRCh38.101.plusEBV.refflat

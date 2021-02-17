#!/usr/bin/env bash

#python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtfToTranscripts.py \
#    --input /home/jboom/Documents/Homo_sapiens.GRCh38.99.with.chr.gtf \
#    > strandInfoGtfVersion99.tsv

python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtfToTranscripts.py \
    --input /home/jboom/Documents/read_threshold_10_talon.sorted.gtf \
    > strandInfoGtf_read_threshold_10_talon.tsv

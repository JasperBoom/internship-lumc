#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#########################
# Run gtf_to_transcripts ensembl:
#########################
python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtf_to_transcripts.py \
    --input /home/jboom/Documents/Homo_sapiens.GRCh38.99.with.chr.gtf \
    > strandInfoGtfVersion99.tsv

#########################
# Run gtf_to_transcripts talon:
#########################
python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtf_to_transcripts.py \
    --input /home/jboom/Documents/read_threshold_10_talon.sorted.gtf \
    > strandInfoGtf_read_threshold_10_talon.tsv
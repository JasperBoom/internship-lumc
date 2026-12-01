#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#################
# Run filter_gtf:
#################
/home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/filter_gtf.py \
    -i /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/TALON_transcripts_complete_list.csv \
    -g /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/Thomaidou_talon_observedOnly.gtf \
    -o /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/filtered.gtf
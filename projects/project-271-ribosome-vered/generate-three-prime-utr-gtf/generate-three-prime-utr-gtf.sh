#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#############
# Run python:
#############
python /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/generate_three_prime_utr_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.transcripts.single.line.fa \
    --length /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.three.prime.utr.single.line.lengths.tbl \
    > /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.three.prime.utr.gtf
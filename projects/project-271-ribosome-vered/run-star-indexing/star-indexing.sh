#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Generate star index:
# ====================
STAR \
    --runThreadN 4 \
    --runMode genomeGenerate \
    --limitGenomeGenerateRAM 200000000000 \
    --genomeDir /home/jboom/lumc-work-storage/project_271/run_star_indexing/star_index \
    --genomeFastaFiles /home/jboom/lumc-work-storage/project_271/run_star_indexing/ensembl.103.transcripts.single.line.fa \
    --sjdbGTFfile /home/jboom/lumc-work-storage/project_271/run_star_indexing/Homo_sapiens.GRCh38.103.sorted.gtf
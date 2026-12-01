#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_sqanti"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=run_sqanti.log
#SBATCH --error=run_sqanti.error
#SBATCH --time=5000:0:0
#SBATCH --partition=all,highmem

# Run sqanti:
# ===========
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/SQANTI3/sqanti3_qc.py \
    --gtf KOE4641.collapsed.gff \
    Homo_sapiens.GRCh38.102.gtf \
    Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    --force_id_ignore \
    --aligner_choice "minimap2" \
    --cpus 5 \
    --output "KOE4641" \
    --dir "KOE4641_PASS"
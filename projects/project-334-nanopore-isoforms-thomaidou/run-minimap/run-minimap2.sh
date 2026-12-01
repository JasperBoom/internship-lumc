#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_minimap2"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=run_minimap2.log
#SBATCH --error=run_minimap2.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run minimap2:
# =============
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/minimap2:2.17--hed695b0_3 \
minimap2 \
    -x splice \
    -t 5 \
    --MD \
    -a \
    -u f \
    -k 15 \
    --secondary=no \
    -o KOE4641_PASS.sam \
    Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    KOE4641_PASS.fastq

# Run samtools view (sam_to_bam):
# ===============================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools view \
    -@ 5 \
    -S \
    -b KOE4641_PASS.sam \
    > KOE4641_PASS.bam

# Run samtools sort:
# ==================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools sort \
    -@ 5 \
    -O SAM \
    -o KOE4641_PASS.sorted.sam \
    KOE4641_PASS.bam

# Run samtools sort:
# ==================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools sort \
    -@ 5 \
    -o KOE4641_PASS.sorted.bam \
    KOE4641_PASS.bam

# Run samtools index:
# ===================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools index \
    -@ 5 \
    -b \
    KOE4641_PASS.sorted.bam
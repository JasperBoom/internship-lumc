#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_gatk"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_gatk.log
#SBATCH --error=run_gatk.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run gatk:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/gatk4:4.1.9.0--py39_0 \
gatk CombineGenotypingArrayVcfs \
    INPUT=/exports/sasc/jboom/SRR7257156.vcf.gz \
    INPUT=/exports/sasc/jboom/SRR7257158.vcf.gz \
    OUTPUT=/exports/sasc/jboom/multi-sample.vcf
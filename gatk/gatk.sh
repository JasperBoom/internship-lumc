#!/usr/bin/env bash
#SBATCH --job-name="gatk"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/gatk.log
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

gatk CombineGenotypingArrayVcfs \
    INPUT=/exports/sasc/jboom/SRR7257156.vcf.gz \
    INPUT=/exports/sasc/jboom/SRR7257158.vcf.gz \
    OUTPUT=/exports/sasc/jboom/multi-sample.vcf \

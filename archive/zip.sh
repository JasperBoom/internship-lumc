#!/usr/bin/env bash
#SBATCH --job-name="zip"
#SBATCH --mem=6G
#SBATCH --cpus-per-task=3
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/zip.log
#SBATCH --time=24:0:0

zip -r /exports/sasc/jboom/small-rna.zip /exports/sasc/jboom/small-rna

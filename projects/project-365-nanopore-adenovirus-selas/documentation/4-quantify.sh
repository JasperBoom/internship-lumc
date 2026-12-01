#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="Quantify"
#SBATCH --mem=400G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/overdracht/flair/Quantify.log
#SBATCH --error=/exports/sasc/jboom/overdracht/flair/Quantify.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Quantify requires a read manifest file that describes the samples.
# More information here: https://github.com/BrooksLabUCSC/flair#flair-quantify

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py quantify \
    --threads 6 \
    --quality 1 \
    --output /exports/sasc/jboom/overdracht/flair/output_prefix \
    --tpm \
    --temp_dir /exports/sasc/jboom/overdracht/flair/temp \
    --reads_manifest /exports/sasc/jboom/overdracht/flair/read.manifest.tsv \
    --isoforms /exports/sasc/jboom/overdracht/flair/collapse_output_isoforms.fa

# --minimap2 M        "path to minimap2 if not in $PATH"
# --threads T         "minimap2 number of threads (4)"
# --samtools SAM      "specify a samtools executable path if not in $PATH
#                      if --quality is also used"
# --quality QUALITY   "minimum MAPQ of read assignment to an isoform. If using
#                      salmon, all alignments are used (1)"
# --output O          "counts matrix output name (counts_matrix.tsv)"
# --salmon SALMON     "path to salmon executable, specify if salmon
#                      quantification is desired"
# --tpm               "specify this flag to output additional file with
#                      expression in TPM"
# --trust_ends        "specify if reads are generated from a long read method
#                      with minimal fragmentation"
# --temp_dir TEMP_DIR "directory to put temporary files. use "./" to indicate
#                      current directory (default: python tempfile directory)"

# --reads_manifest R  "tab delimited file containing sample id, condition,
#                      batch, reads.fq"
# --isoforms I        "fastA of FLAIR collapsed isoforms"
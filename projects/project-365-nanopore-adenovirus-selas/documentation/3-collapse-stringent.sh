#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="Collapse_stringent"
#SBATCH --mem=400G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/jboom/overdracht/flair/Collapse_stringent.log
#SBATCH --error=/exports/sasc/jboom/overdracht/flair/Collapse_stringent.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# This can also be run without --stringent.
# https://github.com/BrooksLabUCSC/flair/issues/165

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py collapse \
    --gtf /exports/sasc/jboom/overdracht/flair/reference.gtf \
    --threads 5 \
    --keep_intermediate \
    --window 100 \
    --support 3 \
    --max_ends 2 \
    --quality 1 \
    --generate_map \
    --stringent \
    --temp_dir /exports/sasc/jboom/overdracht/flair/temp \
    --output /exports/sasc/jboom/overdracht/flair/output_prefix \
    --reads /exports/sasc/jboom/overdracht/flair/sample.fastq \
    --query /exports/sasc/jboom/overdracht/flair/correct_output.bed \
    --genome /exports/sasc/jboom/overdracht/flair/reference.fa

# --gtf F             "gtf annotation file, used for renaming FLAIR isoforms to
#                      annotated isoforms and adjusting"
# --minimap2 M        "path to minimap2 if not in $PATH"
# --threads T         "minimap2 number of threads (4)"
# --promoters P       "promoter regions bed file to identify full-length reads"
# --bedtools B        "bedtools executable path, provide if promoter regions
#                      specified and bedtools is not in $PATH"
# --samtools SAM      "samtools executable path if not in $PATH"
# --window W          "window size for comparing TSS/TES (100)"
# --support S         "minimum number of supporting reads for an isoform (3)"
# --stringent         "specify if all supporting reads need to be full-length
#                      (80% coverage and spanning 25 bp of the first and last
#                      exons)"
# --no_redundant N    "For each unique splice junction chain, report options
#                      include: none--best TSSs/TESs chosen for each unique set
#                      of splice junctions; longest--single TSS/TES chosen to
#                      maximize length; best_only--single most supported
#                      TSS/TES used in conjunction chosen (none)"
# --isoformtss        "when specified, TSS/TES for each isoform will be
#                      determined from supporting reads for individual isoforms
#                      (default: not specified, determined at the gene level)"
# --max_ends MAX_ENDS "maximum number of TSS/TES picked per isoform (2)"
# --trust_ends        "specify if reads are generated from a long read method
#                      with minimal fragmentation"
# --filter E          "Report options include: nosubset--any isoforms that are
#                      a proper set of another isoform are removed;
#                      default--subset isoforms are removed based on support;
#                      comprehensive--default set + all subset isoforms;
#                      ginormous--comprehensive set + single exon
#                      subset isoforms"
# --quality QUALITY   "minimum MAPQ of read assignment to an isoform (1)"
# --keep_intermediate "specify if intermediate files are to be kept for
#                      debugging. Intermediate files include:
#                      promoter-supported reads file, read assignments to
#                      firstpass isoforms (default: not specified)"
# --generate_map      "specify this argument to generate a txt file of which
#                      reads are assigned to each isoform. note: only works if
#                      the quantification method is not using salmon
#                      (default: not specified)"
# --salmon SALMON     "path to salmon executable, specify if salmon
#                      quantification is desired"
# --temp_dir TEMP_DIR "directory to put temporary files. use "./" to indicate
#                      current directory (default: python tempfile directory)"
# --output O          "output file name base for FLAIR isoforms
#                      (default: flair.collapse)"

# --reads R [R ...]   "fastA/fastQ files of raw reads"
# --query Q           "psl file of aligned/corrected reads"
# --genome G          "fastA of reference genome"
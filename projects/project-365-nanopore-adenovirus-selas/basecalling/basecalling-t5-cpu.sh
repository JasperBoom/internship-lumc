#!/usr/bin/env bash

# Copyright (C) 2018 Jasper Boom

# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License version 3 as
# published by the Free Software Foundation.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.

# You should have received a copy of the GNU Affero General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.

#SBATCH --job-name="basecalling_T5_cpu"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=30
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/01_basecalling/basecalling_T5_cpu.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/01_basecalling/basecalling_T5_cpu.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem

#########################
# Run guppy (direct_rna_manual):
#########################
/exports/sasc/project-365-nanopore-adenovirus-selas/src/01_basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --flowcell FLO-MIN106 \
    --kit SQK-RNA002 \
    -i /exports/sasc/project-365-nanopore-adenovirus-selas/data/fast5_files/T5/ \
    -s /exports/sasc/project-365-nanopore-adenovirus-selas/analysis/01_basecalling_cpu_T5/ \
    --trim_strategy "rna" \
    --pt_scaling \
    --as_num_scalers 5 \
    --as_cpu_threads_per_scaler 2 \
    --num_callers 5 \
    --cpu_threads_per_caller 2 \
    --reverse_sequence true \
    --u_substitution false \
    --trim_barcodes \
    --num_barcode_threads 5 \
    --num_alignment_threads 5 \
    --records_per_fastq 0 \
    --compress_fastq \
    --nested_output_folder \
    --verbose_logs


#    --trim_strategy "rna" \ # Trimming strategy to apply: 'dna' or 'rna' (or 'none' to disable trimming).
#    --pt_scaling \ # Enable polyT/adapter max detection for read scaling.
#    --as_num_scalers 5 \ # Number of parallel scalers for adapter scaling.
#    --as_cpu_threads_per_scaler 2 \ # Number of CPU worker threads per adapter scaler.
#    --num_callers 5 \ # Number of parallel basecallers to create.
#    --cpu_threads_per_caller 2 \ # Number of CPU worker threads per basecaller.
#    --reverse_sequence true \ # Reverse the called sequence (for RNA sequencing).
#    --u_substitution true \ # Substitute 'U' for 'T' in the called sequence (for RNA sequencing).
#    --trim_barcodes \ # Trim the barcodes from the output sequences in the FastQ files.
#    --num_barcode_threads 5 \ # Number of worker threads to use for barcoding.
#    --align_ref /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \ # Path to alignment reference.
#    --num_alignment_threads 5 \ # Number of worker threads to use for alignment.
#    --records_per_fastq 0 \ # Maximum number of records per fastq file, 0 means use a single file (per worker, per run id).
#    --compress_fastq \ # Compress fastq output files with gzip.
#    --bam_out \ # Choice of whether to do BAM file output.
#    --nested_output_folder # If flagged output fastq files will be written to a nested folder structure, based on: protocol_group/sample/protocol/qscore_pass_fail/barcode_arrangement/ \
#    --verbose_logs # Enable verbose logs.

#########################
# Additional information:
#     --as_gpu_runners_per_device # Number of runners per GPU device for adapter scaling.
#     --gpu_runners_per_device # Number of runners per GPU device.
#     --barcode_kits # Space separated list of barcoding kit(s) or expansion kit(s) to detect against. Must be in double quotes.
#     --fast5_out # Choice of whether to do fast5 output.
#########################

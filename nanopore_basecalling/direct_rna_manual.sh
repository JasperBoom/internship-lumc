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

#SBATCH --job-name="direct_rna_manual"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=7
#SBATCH --export=ALL
#SBATCH --output=direct_rna_manual.log
#SBATCH --error=direct_rna_manual.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem,short

#########################
# Run guppy (direct_rna_manual):
#########################
/exports/sasc/jboom/project-raquel/src/01_Basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --flowcell FLO-MIN106 \
    --kit SQK-RNA002 \
    -i /exports/sasc/jboom/project-raquel/data/Sequencing/DNA_RNA_Raquel \
    -s /exports/sasc/jboom/project-raquel/data/Basecalling/directRNAmanual \
    --num_callers 3 \
    --records_per_fastq 0 \
    --compress_fastq \
    --reverse_sequence true \
    --u_substitution false \
    --cpu_threads_per_caller 2 \
    --trim_strategy rna \
    --fast5_out \
    --qscore_filtering \
    --min_qscore 7 \
    --nested_output_folder

#########################
# Additional information:
# 
#########################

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

#SBATCH --job-name="direct_rna_methylation"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=7
#SBATCH --export=ALL
#SBATCH --output=direct_rna_methylation.log
#SBATCH --error=direct_rna_methylation.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem,short

#########################
# Run guppy (direct_rna_methylation):
#########################
/exports/sasc/jboom/project-raquel/src/01_Basecalling/ont-guppy-cpu/bin/guppy_basecaller \
    --config dna_r9.4.1_450bps_modbases_dam-dcm-cpg_hac_prom.cfg \
    -i /exports/sasc/jboom/project-raquel/data/Sequencing/DNA_RNA_Raquel \
    -s /exports/sasc/jboom/project-raquel/data/Basecalling/directRNAmethylation \
    --num_callers 3 \
    --records_per_fastq 0 \
    --compress_fastq \
    --fast5_out \
    --cpu_threads_per_caller 2 \
    --qscore_filtering \
    --min_qscore 7 \
    --nested_output_folder

#########################
# Additional information:
# 
#########################

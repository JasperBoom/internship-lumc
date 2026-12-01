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

#SBATCH --job-name="T5_align"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/T5_align.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/T5_align.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair align:
# ================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py align \
    --reads /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T5_fastq_pass.filtered.fastq \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T5/T5.aligned \
    --threads 6 \
    --nvrna \
    --version1.3 \
    --psl

# /exports/sasc/project-365-nanopore-adenovirus-selas/data/fastq_files/T5_fastq_pass.fastq.gz

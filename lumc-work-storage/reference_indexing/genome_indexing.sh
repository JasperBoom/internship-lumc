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

#SBATCH --job-name="genome_indexing"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=genome_indexing.log
#SBATCH --error=genome_indexing.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

genome_file="Mus_musculus.GRCm38.dna.primary_assembly.fa"

# Create genome index:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools faidx \
    ${genome_file}

#########################
# Additional information:
# 
#########################

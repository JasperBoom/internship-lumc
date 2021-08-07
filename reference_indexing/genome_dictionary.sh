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

#SBATCH --job-name="genome_dictionary"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=genome_dictionary.log
#SBATCH --error=genome_dictionary.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

genome_file="Mus_musculus.GRCm38.dna.primary_assembly.fa"

# Create dictionary:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/picard:2.25.6--hdfd78af_0 \
picard CreateSequenceDictionary \
    R=${genome_file} \
    O=${genome_file}.dict

#########################
# Additional information:
# 
#########################

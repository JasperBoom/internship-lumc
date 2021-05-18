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

#SBATCH --job-name="fastq_to_fasta"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=fastq_to_fasta.log
#SBATCH --error=fastq_to_fasta.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

#########################
# Run sed (fastq_to_fasta):
#########################
sed \
    -n '1~4s/^@/>/p;2~4p' /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fastq \
    > /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fasta

#########################
# Additional information:
# 
#########################

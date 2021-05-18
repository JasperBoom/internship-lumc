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

#SBATCH --job-name="index_bam"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=index_bam.log
#SBATCH --error=index_bam.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

############
# Run index:
############
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/HG002_PacBio_GRCh38.bam

############
# Run index:
############
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools index \
    -@ 4 \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam

#########################
# Additional information:
# 
#########################

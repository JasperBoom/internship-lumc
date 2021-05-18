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

#SBATCH --job-name="extract_region"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=extract_region.log
#SBATCH --error=extract_region.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

#####################
# Get unmapped reads:
#####################
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools view \
    -@ 4 \
    -f 4 \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam

#############
# Get region:
#############
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.11--h6270b1f_0 \
samtools view \
    -@ 4 \
    -h \
    -b \
    -o /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.bam \
    /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19.bam \
    chr3:195,568,702-197,736,719

#########################
# Additional information:
# 
#########################

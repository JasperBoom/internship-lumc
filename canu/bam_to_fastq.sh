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

#SBATCH --job-name="bam_to_fastq"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=bam_to_fastq.log
#SBATCH --error=bam_to_fastq.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

#########################
# Run bedtools (bamtofastq):
#########################
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/bedtools:2.29.2--hc088bd4_0 \
bedtools bamtofastq \
    -i /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.bam \
    -fq /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_UNALIGNED.fastq

#########################
# Run bedtools (bamtofastq):
#########################
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/bedtools:2.29.2--hc088bd4_0 \
bedtools bamtofastq \
    -i /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.bam \
    -fq /exports/sasc/jboom/project-karoly/data/CHM1_PacBio_hg19_REGION.fastq

#########################
# Additional information:
# 
#########################

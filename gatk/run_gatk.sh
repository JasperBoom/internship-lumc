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

#SBATCH --job-name="run_gatk"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_gatk.log
#SBATCH --error=run_gatk.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

###########
# Run gatk:
###########
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/gatk4:4.1.9.0--py39_0 \
gatk CombineGenotypingArrayVcfs \
    INPUT=/exports/sasc/jboom/SRR7257156.vcf.gz \
    INPUT=/exports/sasc/jboom/SRR7257158.vcf.gz \
    OUTPUT=/exports/sasc/jboom/multi-sample.vcf

#########################
# Additional information:
# 
#########################

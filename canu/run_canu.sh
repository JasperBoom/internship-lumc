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

#SBATCH --job-name="run_canu"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_canu.log
#SBATCH --error=run_canu.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

###########
# Run canu:
###########
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/canu:2.1.1--he1b5a44_0 \
    -p karoly \
    -d /exports/sasc/jboom/project-karoly-canu/analysis/01_BIOWDL \
    genomeSize=2000000 \
    -pacbio-raw /exports/sasc/jboom/project-karoly-canu/data/*.fasta \
    useGrid=false \
    minReadLength=800

#########################
# Additional information:
# 
#########################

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

#SBATCH --job-name="fix_headers"
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=fix_headers.log
#SBATCH --error=fix_headers.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run fix_headers:
for flFastq in /exports/sasc/project-340-RNAseqArensFloor/data/*.fastq.gz
do
    flOutput="${flFastq::-9}_fixed.fastq"
    python3 /exports/sasc/project-340-RNAseqArensFloor/data/fix_headers.py \
        --input ${flFastq} \
        --output ${flOutput}
done

#########################
# Additional information:
# 
#########################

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

#SBATCH --job-name="run_samtools"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_samtools.log
#SBATCH --error=run_samtools.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run samtools:
samtools view -S \
    -b /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.sam \
    > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.bam

#########################
# Additional information:
# 
#########################

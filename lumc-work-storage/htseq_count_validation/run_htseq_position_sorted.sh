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

#SBATCH --job-name="run_htseq_position_sorted"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_htseq_position_sorted.log
#SBATCH --error=run_htseq_position_sorted.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run htseq-count:
htseq-count \
    -f bam \
    -r pos \
    -s reverse \
    /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.bam \
    /exports/genomes/species/H.sapiens/GRCh38_no_alt_analysis_set/annotation/features/ensembl_94/Homo_sapiens.GRCh38.94.correctedContigs.gtf \
    > /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/SARC002_POSITIONSORTED.tbl

#########################
# Additional information:
# 
#########################

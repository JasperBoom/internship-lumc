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

#SBATCH --job-name="prepDE"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/prepDE.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/prepDE.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Aligned:
/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/prepDE.py \
    --input=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/sample_list_aligned.txt \
    -g /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/gene_count_matrix_aligned.csv \
    -t /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/transcript_count_matrix_aligned.csv \
    --length=1300

# Corrected:
/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/prepDE.py \
    --input=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/scripts/sample_list_corrected.txt \
    -g /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/gene_count_matrix_corrected.csv \
    -t /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/transcript_count_matrix_corrected.csv \
    --length=1300

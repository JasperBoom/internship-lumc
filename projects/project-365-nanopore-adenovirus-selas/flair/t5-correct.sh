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

#SBATCH --job-name="T5_correct"
#SBATCH --mem=200G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T5_correct.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T5_correct.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair correct:
# ==================
python /exports/sasc/project-334-Thomaidou/src/41_flair/flair/flair.py \
    correct \
    --nvrna \
    --threads 6 \
    --window 10 \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/correct/w10/T5/T5.corrected \
    --print_check \
    --query /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T5/T5.aligned.bed \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \
    --gtf /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/AdV-lumc007_LUMC.gtf

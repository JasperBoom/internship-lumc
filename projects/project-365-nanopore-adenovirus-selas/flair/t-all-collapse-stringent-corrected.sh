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

#SBATCH --job-name="T_All_collapse_stringent_corrected"
#SBATCH --mem=400G
#SBATCH --cpus-per-task=5
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_collapse_stringent_corrected.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_collapse_stringent_corrected.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair collapse:
# ===================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py collapse \
    --gtf /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/AdV-lumc007_LUMC.gtf \
    --threads 5 \
    --keep_intermediate \
    --window 100 \
    --support 3 \
    --max_ends 2 \
    --quality 1 \
    --generate_map \
    --stringent \
    --temp_dir /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10 \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.corrected \
    --reads /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T.All.fastq.pass.filtered.fastq \
    --query /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/correct/w10/T.All.corrected.bed \
    --genome /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa

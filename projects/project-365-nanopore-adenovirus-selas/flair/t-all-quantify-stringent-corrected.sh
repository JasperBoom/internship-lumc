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

#SBATCH --job-name="T_All_quantify_stringent_corrected"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_quantify_stringent_corrected.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10/T_All_quantify_stringent_corrected.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run flair correct:
# ==================
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/flair:1.5--3 \
flair.py quantify \
    --threads 6 \
    --quality 1 \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/quantify/w10/T.All.quantify.stringent.corrected \
    --tpm \
    --temp_dir /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/logs/w10 \
    --reads_manifest /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/scripts_w10/read.manifest.tsv \
    --isoforms /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.corrected.isoforms.fa

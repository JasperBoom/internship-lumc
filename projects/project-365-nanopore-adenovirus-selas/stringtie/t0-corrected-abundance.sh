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

#SBATCH --job-name="T0_corrected_abundance"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T0_corrected_abundance.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/T0_corrected_abundance.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/stringtie:2.1.7--h978d192_0 \
stringtie \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T0.aligned.sorted.bam \
    -G /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/collapse/w10/T.All.collapse.stringent.corrected.isoforms.gtf \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_corrected/T0_corrected.gtf \
    -L \
    -v \
    -p 6 \
    -A /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_corrected/T0_corrected_abundance.tsv \
    --viral \
    -e

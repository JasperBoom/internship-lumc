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

#SBATCH --job-name="IsoQuant"
#SBATCH --mem=200G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/logs/IsoQuant.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/logs/IsoQuant.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/isoquant:1.2.2--hdfd78af_0 \
isoquant.py \
    --output /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/output \
    --debug \
    --genedb /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/AdV-lumc007_LUMC.gtf \
    --reference /exports/sasc/project-365-nanopore-adenovirus-selas/data/reference/WT_AdV-lumc007_WGS.fa \
    --bam /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T1.sorted.bam /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T2.sorted.bam /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T3.sorted.bam /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T4.sorted.bam /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T5.sorted.bam \
    --data_type nanopore \
    --stranded none \
    --check_canonical \
    --threads 4 \
    --labels "T1" "T2" "T3" "T4" "T5" \
    --keep_tmp

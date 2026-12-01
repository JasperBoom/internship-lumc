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

#SBATCH --job-name="T1_NanoStat"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/logs/T1_NanoStat.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/logs/T1_NanoStat.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/nanostat:1.5.0--py_0 \
NanoStat \
    --outdir /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered \
    --prefix "T1_" \
    --name "NanoStat" \
    --threads 4 \
    --fastq /exports/sasc/project-365-nanopore-adenovirus-selas/src/04_filtering/filtered/T1_fastq_pass.filtered.fastq.gz

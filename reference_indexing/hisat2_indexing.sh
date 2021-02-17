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

#SBATCH --job-name="Hisat2"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=Hisat2.log
#SBATCH --error=Hisat2.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/hisat2:2.2.1--he1b5a44_2 \
hisat2_extract_splice_sites.py \
    --verbose \
    Mus_musculus.GRCm38.102.gtf \
    > Mus_musculus.GRCm38.102.ss

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/hisat2:2.2.1--he1b5a44_2 \
hisat2_extract_exons.py \
    --verbose \
    Mus_musculus.GRCm38.102.gtf \
    > Mus_musculus.GRCm38.102.exon

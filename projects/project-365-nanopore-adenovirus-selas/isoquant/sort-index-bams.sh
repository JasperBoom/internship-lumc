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

#SBATCH --job-name="Sort_Index"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=4
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/logs/Sort_Index.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/logs/Sort_Index.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# T1:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools sort \
    --output-fmt BAM \
    --threads 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T1/T1.aligned.bam \
    > /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T1.sorted.bam

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools index \
    -b \
    -@ 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T1.sorted.bam

# T2:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools sort \
    --output-fmt BAM \
    --threads 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T2/T2.aligned.bam \
    > /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T2.sorted.bam

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools index \
    -b \
    -@ 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T2.sorted.bam

# T3:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools sort \
    --output-fmt BAM \
    --threads 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T3/T3.aligned.bam \
    > /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T3.sorted.bam

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools index \
    -b \
    -@ 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T3.sorted.bam

# T4:
/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools sort \
    --output-fmt BAM \
    --threads 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T4/T4.aligned.bam \
    > /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T4.sorted.bam

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \
samtools index \
    -b \
    -@ 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T4.sorted.bam

# T5:
samtools sort \
    --output-fmt BAM \
    --threads 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T5/T5.aligned.bam \
    > /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T5.sorted.bam

samtools index \
    -b \
    -@ 4 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/06_isoquant/bams/T5.sorted.bam

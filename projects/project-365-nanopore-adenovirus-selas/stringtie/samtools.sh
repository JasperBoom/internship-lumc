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

#SBATCH --job-name="Samtools"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Samtools.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Samtools.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# T0:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T0.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T0/T0.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T0.aligned.sorted.bam

# T1:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T1.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T1/T1.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T1.aligned.sorted.bam

# T2:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T2.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T2/T2.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T2.aligned.sorted.bam

# T3:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T3.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T3/T3.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T3.aligned.sorted.bam

# T4:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T4.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T4/T4.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T4.aligned.sorted.bam

# T5:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools sort \
    -o /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T5.aligned.sorted.bam \
    --threads 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/02_flair/align/T5/T5.aligned.bam

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.13--h8c37831_0 \
samtools index \
    -b \
    -@ 6 \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/bams/T5.aligned.sorted.bam

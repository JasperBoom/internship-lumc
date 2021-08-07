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

#SBATCH --job-name="Process"
#SBATCH --mem=1G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=log.log
#SBATCH --error=error.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Get job information:
scontrol show job <jobid>

showuserjobs

sprio -l

squeue -u jboom1 -o "%.18i %.9P %.8j %.8u %.2t %.10M %.6D %R %S"
squeue -o '%.18i %.9P %.8j %.8u %.8T %.8C %.8m %.10M %.9l %.6D %R'

sacct -j 197001 -l -u jboom1n | less -SN
sacct -j 197001 --format JobID,JobName%30,Submit,Start,End,Elapsed,ExitCode,MaxRSS,NCPUS,MaxVMSize,ReqMem

# Run cromwell:
java \
    -Xmx5G \
    -Dconfig.file=/exports/sasc/common/cromwell_config/SLURM_51_singularity.conf \
    -jar /exports/sasc/common/cromwell_jars/cromwell-51/cromwell-51.jar \
    run \
    -i inputs.json \
    -o options.json \
    workflow.wdl \
    2>&1 | tee pipeline.log

# Activate a docker container within a script:
/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/star:2.7.5a--0 \

/share/software/singularity/3.8.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/samtools:1.12--h9aed4be_1 \

# Activate a conda environment within a script:
source /exports/sasc/jboom/miniconda3/bin/activate fastqc

#########################
# Additional information:
# 
#########################

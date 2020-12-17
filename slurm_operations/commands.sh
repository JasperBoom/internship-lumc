#!/usr/bin/env bash
#SBATCH --job-name="Process"
#SBATCH --mem=12G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=log.log
#SBATCH --error=error.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem,short

scontrol show job <jobid>

sprio -l

squeue -u jboom1 -o "%.18i %.9P %.8j %.8u %.2t %.10M %.6D %R %S"
squeue  -o '%.18i %.9P %.8j %.8u %.8T %.8C %.8m %.10M %.9l %.6D %R'

sacct -j 197001 -l -u jboom | less -SN
sacct -j 197001 --format JobID,JobName%30,Submit,Start,End,Elapsed,ExitCode,MaxRSS,NCPUS,MaxVMSize,ReqMem

java \
    -Xmx3G \
    -Dconfig.file=/exports/sasc/common/cromwell_config/SLURM_51_singularity.conf \
    -jar /exports/sasc/common/cromwell_jars/cromwell-51/cromwell-51.jar \
    run \
    -i inputs.json \
    -o options.json \
    workflow.wdl \
    2>&1 | tee pipeline.log

/share/software/singularity/3.6.3/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/star:2.7.5a--0 \

source /exports/sasc/jboom/miniconda3/bin/activate fastqc

/share/software/singularity/3.6.3/bin/singularity exec --containall --bind /exports docker://biocontainers/talon:v4.4.2_cv1 \

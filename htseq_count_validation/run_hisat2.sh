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

#SBATCH --job-name="run_hisat2"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_hisat2.log
#SBATCH --error=run_hisat2.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run hisat2:
hisat2 \
    -p 4 \
    -x /exports/sasc/project-307-KarolyRNAseq/src/01_BIOWDL/reference/hisat2 \
    -1 /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/cutadapt_EGAR00001508561_SARC002.R1.fastq.gz \
    -2 /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/cutadapt_EGAR00001508561_SARC002.R1.fastq.gz \
    -S /exports/sasc/jboom/project-htseqtest-307/PipelineCutadaptFile_SecondRun_SARC002/HISAT2_OUTPUT.sam \
    --rg-id rg1 \
    --rg "SM:SARC002" \
    --rg "LB:lib1" \
    --rg "PL:illumina" \
    --dta

#########################
# Additional information:
# 
#########################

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

#SBATCH --job-name="pycoQC_T_All"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/pycoQC_T_All.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/logs/pycoQC_T_All.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

/share/software/singularity/3.7.0/bin/singularity exec --containall --bind /exports docker://quay.io/biocontainers/pycoqc:2.5.2--py_0 \
pycoQC \
    --summary_file /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T0.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T1.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T2.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T3.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T4.txt /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/summary_files/sequencing_summary_T5.txt \
    --html_outfile /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/pycoqc/T_All.html \
    --json_outfile /exports/sasc/project-365-nanopore-adenovirus-selas/src/03_qc/pycoqc/T_All.json \
    --min_pass_qual 7 \
    --min_pass_len 0 \
    --min_barcode_percent 0.1 \
    --report_title "Sample T_All"

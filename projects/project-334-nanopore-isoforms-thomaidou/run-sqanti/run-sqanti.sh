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

#SBATCH --job-name="run_sqanti"
#SBATCH --mem=30G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=run_sqanti.log
#SBATCH --error=run_sqanti.error
#SBATCH --time=5000:0:0
#SBATCH --partition=all,highmem

# Run sqanti:
# ===========
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/SQANTI3/sqanti3_qc.py \
    --gtf KOE4641.collapsed.gff \
    Homo_sapiens.GRCh38.102.gtf \
    Homo_sapiens.GRCh38.dna.primary_assembly.fa \
    --force_id_ignore \
    --aligner_choice "minimap2" \
    --cpus 5 \
    --output "KOE4641" \
    --dir "KOE4641_PASS"

# Additional information:
# =======================
#

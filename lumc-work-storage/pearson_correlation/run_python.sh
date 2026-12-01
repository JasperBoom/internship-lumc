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

#SBATCH --job-name="run_python"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=run_python.log
#SBATCH --error=run_python.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run python script:
/home/jboom/Temp/lumc-work-storage/pearson_correlation/fix_sample_names.py \
    --input "/home/jboom/Documents/project-335/HRD_scores.txt" \
    --count "/home/jboom/Documents/project-335/FPKM_CountTable.tsv"

#########################
# Additional information:
# 
#########################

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

# MON3619_CHR11:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/CHR11/MON3619.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3619_CHR11/MON3619_CHR11.csv"

# MON3619_CHR11_Filtered:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/CHR11Filtered/MON3619.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3619_CHR11_Filtered/MON3619_CHR11_Filtered.csv"

# KOE4641:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4641_PASS/KOE4641.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4641/KOE4641.csv"

# KOE4642:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4642_PASS/KOE4642.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4642/KOE4642.csv"

# KOE4643:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4643_PASS/KOE4643.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4643/KOE4643.csv"

# KOE4644:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4644_PASS/KOE4644.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4644/KOE4644.csv"

# MON3618:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/MON3618_PASS/MON3618.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3618/MON3618.csv"

# MON3619:
calculate_abundance.py \
    --input "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/MON3619_PASS/MON3619.collapsed.group.txt" \
    --output "/exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3619/MON3619.csv"

#########################
# Additional information:
# 
#########################

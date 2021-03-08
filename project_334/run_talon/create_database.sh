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

#SBATCH --job-name="create_database"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=create_database.log
#SBATCH --error=create_database.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon_initialize_database:
# ==============================
talon_initialize_database \
    --f=gencode.v33.annotation.gtf \
    --g="hg38" \
    --a="gencode_v33" \
    --o=sample_name

# Additional information:
# =======================
#

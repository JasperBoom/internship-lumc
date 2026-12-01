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

#SBATCH --job-name="run_talon"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=run_talon.log
#SBATCH --error=run_talon.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon:
# ==========
talon \
    --f sample_name.csv \
    --db sample_name.db \
    --build "hg38" \
    --threads 5 \
    --o sample_name

# Additional information:
# =======================
#
